#if (os(macOS) || os(Linux)) && !DEBUG
    import Akamai_PropertyManager
    import Benchmark
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failures and the refusal coder`() {
            let refusal = Akamai.PropertyManager.Failure.Refusal()
            let refused = HTTP.Router.Response(status: .notFound, headers: [], content: nil)
            Self.record("Akamai.PropertyManager.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Akamai.PropertyManager.Failure.unreachable(Akamai.PropertyManager.Failure.unreadable))
            }
            Self.record("Akamai.PropertyManager.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Akamai.PropertyManager.Failure.unreadable(HTTP.Router.Error.mismatch))
            }
            // CEILING: The failure holds its problem in a box, for a problem is large.
            Self.record("Akamai.PropertyManager.Failure.Refusal.parse(_:)", expected: 1) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    Benchmark.consume(try refusal.parse(&response))
                } catch {}
            }
            Self.record("Akamai.PropertyManager.Failure.Refusal.serialize(_:into:)", expected: 1) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    try refusal.serialize(.refused(.notFound, nil), into: &response)
                } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
