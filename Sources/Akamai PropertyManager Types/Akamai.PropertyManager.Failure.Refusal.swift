public import Akamai
import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Akamai.PropertyManager.Failure {
    public struct Refusal: Hashable, Sendable {
        public init() {}
    }
}

extension Akamai.PropertyManager.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Akamai.PropertyManager.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Akamai.PropertyManager.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var problem: Akamai.PropertyManager.Problem?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                problem = try Akamai.PropertyManager.Problem.coder.parse(content.span)
            } catch {
                problem = nil
            }
        }
        input.content = nil
        return .refused(input.status, problem)
    }

    public func serialize(_ output: Akamai.PropertyManager.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let problem) = output else { throw .unprintable }
        buffer.status = status
        guard let problem else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Akamai.PropertyManager.Problem.coder.serialize(problem, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}
