#if (os(macOS) || os(Linux)) && !DEBUG
    import Akamai_Edge_Grid
    import Akamai_PropertyManager
    import Akamai_PropertyManager_HTTP_Client
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Origin of a host`() {
            let host: Akamai.PropertyManager.Host = "akab-example.luna.akamaiapis.net"
            Self.record("Akamai.PropertyManager.origin(of:)", expected: 3) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Akamai.PropertyManager.origin(of: host))
                } catch {}
            }
        }

        @Test
        func `Client that signs`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://akab-example.luna.akamaiapis.net")
            let credential = Akamai.EdgeGrid.Credential(client: "client", secret: "secret", access: "access")
            Self.record("Akamai.PropertyManager.client(at:credential:prefixes:now:nonce:over:)", expected: 15) {
                Benchmark.consume(
                    Akamai.PropertyManager.client(at: origin, credential: credential, now: { 1 }, nonce: { .init("nonce") }, over: network)
                )
            }
        }
    }
#endif
