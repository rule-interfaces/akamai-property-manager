public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchTransfer: Hashable, Sendable, JSON.Coded {
        public var op: Akamai.PropertyManager.PatchTransfer.Op
        public var path: String
        public var from: String

        public init(op: Akamai.PropertyManager.PatchTransfer.Op, path: String, from: String) {
            self.op = op
            self.path = path
            self.from = from
        }
    }
}

extension Akamai.PropertyManager.PatchTransfer.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "move": .move
            case "copy": .copy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .move: "move"
        case .copy: "copy"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.PatchTransfer {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case move
        case copy
        case other(String)
    }
}
