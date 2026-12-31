#if HTTPClient
    import Akamai_Edge_Grid
    import Akamai_PropertyManager
    import Akamai_PropertyManager_HTTP_Client
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    @Suite struct `Akamai.PropertyManager.origin Tests` {}

    extension `Akamai.PropertyManager.origin Tests` {
        actor Wire {
            var sent: [HTTP.Router.Request] = []
            func record(_ request: HTTP.Router.Request) { sent.append(request) }
        }

        static let credential = Akamai.EdgeGrid.Credential(client: "client", secret: "secret", access: "access")

        static func created(prefixes: Akamai.PropertyManager.Prefixes) async throws -> HTTP.Router.Request {
            let wire = Wire()
            let network = HTTP.Client { request throws(HTTP.Client.Error) in
                await wire.record(request)
                let body = #"{"propertyLink":"/papi/v1/properties/prp_173137"}"#
                return HTTP.Router.Response(status: .created, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Akamai.PropertyManager.client(
                at: Akamai.PropertyManager.origin(of: "akab-example.luna.akamaiapis.net"),
                credential: credential,
                prefixes: prefixes,
                now: { 1_395_430_461 },
                nonce: { .init("nonce") },
                over: network
            )
            let reply = try await Akamai.PropertyManager.Path(Akamai.PropertyManager.API(over: client)).properties.create(
                contractId: "ctr_1",
                groupId: "grp_2",
                productId: "prd_Alta",
                propertyName: "my.new.property1.com",
                ruleFormat: "v2018-09-12"
            )
            #expect(reply.propertyLink == "/papi/v1/properties/prp_173137")
            return try #require(await wire.sent.first)
        }

        @Test
        func `the client sends a whole request to the host, signed over what is sent`() async throws {
            let request = try await Self.created(prefixes: .shown)
            let content = (request.content ?? []).map(\.bitPattern)
            let path = "/papi/v1/properties?contractId=ctr_1&groupId=grp_2"

            #expect(request.method == .post)
            #expect(request.target.reference == "https://akab-example.luna.akamaiapis.net" + path)
            #expect(request.headers[Akamai.PropertyManager.Prefixes.field].map(\.text) == ["true"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: content, as: UTF8.self) == #"{"productId":"prd_Alta","propertyName":"my.new.property1.com","ruleFormat":"v2018-09-12"}"#)
            #expect(
                request.headers[.authorization].map(\.text) == [
                    Akamai.EdgeGrid.authorization(
                        of: try #require(.init(method: "POST", url: IETF.RFC.`3986`.URI(unchecked: "https://akab-example.luna.akamaiapis.net" + path), content: content)),
                        at: .init(epoch: .seconds(1_395_430_461)),
                        nonce: .init("nonce"),
                        credential: Self.credential
                    )
                ]
            )
        }

        @Test
        func `the client asks for identifiers without their prefixes`() async throws {
            let request = try await Self.created(prefixes: .omitted)
            #expect(request.headers[Akamai.PropertyManager.Prefixes.field].map(\.text) == ["false"])
        }
    }
#endif
