import Akamai_PropertyManager
import Akamai_PropertyManager_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Akamai.PropertyManager.API Tests` {}

extension `Akamai.PropertyManager.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func same(_ one: JSON, _ other: JSON) -> Bool {
        if let one = one.object, let other = other.object {
            let others = Dictionary(uniqueKeysWithValues: other.map { ($0.key, $0.value) })
            return one.count == other.count && one.allSatisfy { member in others[member.key].map { same(member.value, $0) } ?? false }
        }
        if let one = one.array, let other = other.array {
            return one.count == other.count && zip(one, other).allSatisfy { same($0, $1) }
        }
        return one == other
    }

    static func answering(
        _ status: IETF.RFC.`9110`.Status,
        _ body: Swift.String = "",
        headers: [IETF.RFC.`9110`.Field] = []
    ) -> Akamai.PropertyManager.Path {
        Akamai.PropertyManager.Path(
            Akamai.PropertyManager.API(sending: { _ in
                var response = HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
                for field in headers { response.headers.append(field) }
                return response
            })
        )
    }

    static func field(_ name: Swift.String, _ value: Swift.String) -> IETF.RFC.`9110`.Field {
        IETF.RFC.`9110`.Field(name: .init(unchecked: name), value: .init(unchecked: value))
    }

    static let tree = #"""
        {"accountId":"act_A-CCT5678","propertyId":"prp_173136","propertyVersion":3,"etag":"a9df","ruleFormat":"v2023-01-05",
        "rules":{"name":"default","options":{"is_secure":false},
        "behaviors":[{"name":"origin","options":{"hostname":"origin.test.com","httpPort":80,"compress":true}}],
        "children":[{"name":"Images","criteriaMustSatisfy":"any","criteria":[{"name":"fileExtension","options":{"values":["png"]}}],"behaviors":[],
        "children":[{"name":"Large","behaviors":[{"name":"caching","locked":true,"options":{"ttl":"1d"}}]}]}]},
        "warnings":[{"type":"https://problems.luna.akamaiapis.net/papi/v0/unstable_rule_format","currentRuleFormat":"latest","suggestedRuleFormat":"v2023-01-05"}]}
        """#

    @Test
    func `a rule tree is read with the rules nested in it, and written back as it was`() async throws {
        let version = Self.answering(.ok, Self.tree, headers: [Self.field("ETag", "\"a9df\"")]).property("prp_173136").version(3)
        let reply = try await version.rules.getReply()
        let rule = try #require(reply.body.rules)
        let images = try #require(rule.children?.first)

        #expect(reply.headers.eTag == "\"a9df\"")
        #expect(rule.options?.isSecure == false)
        #expect(images.criteriaMustSatisfy == .any)
        #expect(images.criteria?.first?.name == "fileExtension")
        #expect(images.children?.first?.behaviors?.first?.locked == true)
        #expect(reply.body.warnings?.first?.suggestedRuleFormat == "v2023-01-05")
        #expect(try Self.same(Akamai.PropertyManager.PropertyRules.coder.json(reply.body), Self.json(Self.tree)))
    }

    @Test
    func `the example of a patch of a rule tree is sent as a JSON Patch, only where the tree is unchanged`() throws {
        let example = #"[{"op":"replace","path":"/rules/options/is_secure","value":true},{"op":"replace","path":"/rules/children/0/name","value":"Handle /my-path"}]"#
        let call = Akamai.PropertyManager.API.Call.properties(
            .versions(
                .rules(
                    .update(
                        .init(
                            propertyId: "prp_173136",
                            propertyVersion: 3,
                            .init(dryRun: true),
                            .init(ifMatch: "\"a9df\""),
                            [
                                .patchWrite(.init(op: .replace, path: "/rules/options/is_secure", value: true)),
                                .patchWrite(.init(op: .replace, path: "/rules/children/0/name", value: "Handle /my-path")),
                            ]
                        )
                    )
                )
            )
        )
        let request = try Akamai.PropertyManager.API.router.request(for: call)

        #expect(request.method == .patch)
        #expect(request.target.reference == "/papi/v1/properties/prp_173136/versions/3/rules?dryRun=true")
        #expect(request.headers[.contentType].map(\.text) == ["application/json-patch+json"])
        #expect(request.headers[.ifMatch].map(\.text) == ["\"a9df\""])
        #expect(try Self.same(Self.json(Self.text(request.content)), Self.json(example)))
        #expect(try Akamai.PropertyManager.API.Laws.reads(call))
    }

    @Test(arguments: [
        #"{"op":"move","from":"/rules/children/0","path":"/rules/children/1"}"#,
        #"{"op":"remove","path":"/rules/children/0"}"#,
        #"{"op":"test","path":"/rules/name","value":"default"}"#,
    ])
    func `each kind of patch operation is read as itself and written back`(example: Swift.String) throws {
        let operation = try Akamai.PropertyManager.PatchOperation.coder.parse(json: Self.json(example))
        if case .other = operation { Issue.record("read as no kind") }
        #expect(try Self.same(Akamai.PropertyManager.PatchOperation.coder.json(operation), Self.json(example)))
    }

    @Test
    func `the example of an activation is read and written back`() async throws {
        let example =
            #"{"accountId":"act_A-CCT3456","contractId":"ctr_K-0N7RAK71","groupId":"grp_15225","activations":{"items":[{"activationId":"atv_1696985","activationType":"ACTIVATE","fmaActivationState":"steady","network":"STAGING","note":"Sample activation","propertyId":"prp_173136","propertyName":"example.com","propertyVersion":1,"status":"PENDING","submitDate":"2014-03-02T02:22:12Z","updateDate":"2014-03-01T21:12:57Z","notifyEmails":["you@example.com","them@example.com"],"fallbackInfo":{"canFastFallback":true,"fallbackVersion":10,"fastFallbackAttempted":false,"fastFallbackExpirationTime":1506451772,"steadyStateTime":1506448172}}]}}"#
        let activations = try await Self.answering(.ok, example).property("prp_173136").activations.list()
        let activation = try #require(activations.activations?.items?.first)

        #expect(activation.status == .pending)
        #expect(activation.network == .staging)
        #expect(activation.submitDate.value != nil)
        #expect(activation.fallbackInfo?.fallbackVersion == 10)
        #expect(try Self.same(Akamai.PropertyManager.PropertyActivations.coder.json(activations), Self.json(example)))
    }

    @Test
    func `an activation in production states its compliance record`() throws {
        let record = Akamai.PropertyManager.ComplianceRecord.compliant(
            .init(customerEmail: "you@example.com", peerReviewedBy: "them@example.com", unitTested: true)
        )
        let text = #"{"noncomplianceReason":"NONE","customerEmail":"you@example.com","peerReviewedBy":"them@example.com","unitTested":true}"#
        #expect(try Self.same(Akamai.PropertyManager.ComplianceRecord.coder.json(record), Self.json(text)))
        #expect(try Akamai.PropertyManager.ComplianceRecord.coder.parse(json: Self.json(text)) == record)
    }

    @Test
    func `the hostnames of an account are read, each with the network it has`() async throws {
        let example =
            #"{"accountId":"act_A-CCT3456","hostnames":{"currentItemCount":2,"totalItems":2,"items":[{"cnameFrom":"www.example.com","stagingCertType":"CPS_MANAGED","stagingCnameTo":"www.example.com.edgekey.net"},{"cnameFrom":"www.example2.com","productionCertType":"CCM","productionCnameTo":"www.example2.com.edgekey.net"}]}}"#
        let items = try await Self.answering(.ok, example).hostnames.list().hostnames.items

        #expect(items.map(\.stagingCertType) == [.cpsManaged, nil])
        #expect(items.map(\.productionCertType) == [nil, .ccm])
    }

    @Test
    func `the latest version gives its address, or the version where the client followed it`() async throws {
        let address = "/papi/v1/properties/prp_173136/versions/2"
        let moved = Self.answering(.found, #"{"versionLink":"\#(address)"}"#, headers: [Self.field("Location", address)])
        #expect(try await moved.property("prp_173136").versions.latest.getReply().headers.location == address)

        let followed = Self.answering(
            .ok,
            #"{"propertyId":"prp_173136","versions":{"items":[{"etag":"e","productId":"prd_Alta","productionStatus":"INACTIVE","propertyVersion":2,"stagingStatus":"ACTIVE","updatedByUser":"u","updatedDate":"2014-05-10T19:06:13Z"}]}}"#
        )
        let versions = try await followed.property("prp_173136").versions.latest.getReply().body
        #expect(versions?.versions?.items?.first?.propertyVersion == 2)
    }

    @Test(arguments: [
        (
            Akamai.PropertyManager.API.Call.properties(.versions(.latest(.get(.init(propertyId: "prp_1", .init(activatedOn: .staging)))))),
            "/papi/v1/properties/prp_1/versions/latest?activatedOn=STAGING"
        ),
        (Akamai.PropertyManager.API.Call.includes(.list(.init(.init(contractId: "ctr_1", groupId: "grp_2")))), "/papi/v1/includes?contractId=ctr_1&groupId=grp_2"),
        (Akamai.PropertyManager.API.Call.schemas(.products(.get(.init(productId: "prd_Alta", ruleFormat: "latest", .init())))), "/papi/v1/schemas/products/prd_Alta/latest"),
        (Akamai.PropertyManager.API.Call.bulk(.activations(.get(.init(bulkActivationId: 234, .init())))), "/papi/v1/bulk/activations/234"),
    ])
    func `a call is written to its address and read back`(call: Akamai.PropertyManager.API.Call, reference: Swift.String) throws {
        #expect(try Akamai.PropertyManager.API.router.request(for: call).target.reference == reference)
        #expect(try Akamai.PropertyManager.API.Laws.reads(call))
    }

    @Test
    func `a refusal gives Akamai's problem, or the status alone where the reply holds none`() async throws {
        let body =
            #"{"type":"https://problems.luna.akamaiapis.net/papi/v0/http/bad-request","title":"Bad Request","detail":"Please check the syntax.","status":400,"errors":[{"type":"x","detail":"no contract"}]}"#
        do throws(Akamai.PropertyManager.Failure) {
            _ = try await Self.answering(.badRequest, body).groups.list()
            Issue.record("no refusal")
        } catch {
            guard case .refused(.badRequest, let problem?) = error else {
                Issue.record("another failure: \(error)")
                return
            }
            #expect(problem.title == "Bad Request")
            #expect(problem.errors?.first?.detail == "no contract")
            var response = HTTP.Router.Response(status: .ok)
            try Akamai.PropertyManager.Failure.refusal.serialize(error, into: &response)
            #expect(try Akamai.PropertyManager.Failure.refusal.parse(&response) == error)
        }
        await #expect(throws: Akamai.PropertyManager.Failure.refused(.badGateway, nil)) {
            _ = try await Self.answering(.badGateway, "Bad Gateway").groups.list()
        }
    }

    @Test
    func `a transport that fails gives unreachable`() async {
        struct Offline: Swift.Error {}
        let api = Akamai.PropertyManager.API(sending: { _ async throws(Offline) -> HTTP.Router.Response in throw Offline() })

        await #expect(throws: Akamai.PropertyManager.Failure.unreachable) {
            _ = try await Akamai.PropertyManager.Path(api).property("prp_173136").delete()
        }
    }

    @Test
    func `a reply that cannot be read gives unreadable`() async {
        await #expect(throws: Akamai.PropertyManager.Failure.unreadable) {
            _ = try await Self.answering(.ok, "Bad Gateway").property("prp_173136").delete()
        }
    }
}
