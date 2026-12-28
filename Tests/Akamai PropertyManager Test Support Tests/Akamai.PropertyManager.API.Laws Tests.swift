import Akamai_PropertyManager
import Akamai_PropertyManager_Test_Support
import Testing

@Suite struct `Akamai.PropertyManager.API.Laws Tests` {}

extension `Akamai.PropertyManager.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Akamai.PropertyManager.API.Call = .properties(.delete(.init(propertyId: "prp_173136", .init())))
        let api = Akamai.PropertyManager.API(sending: { request in
            guard request.target.reference == "/papi/v1/properties/prp_173136" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"message":"Deletion Successful."}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Akamai.PropertyManager.API.router.request(for: call).target.reference == "/papi/v1/properties/prp_173136")
        #expect(try Akamai.PropertyManager.API.Laws.reads(call))
        #expect(try await Akamai.PropertyManager.Path(api).property("prp_173136").delete().message == "Deletion Successful.")
    }
}
