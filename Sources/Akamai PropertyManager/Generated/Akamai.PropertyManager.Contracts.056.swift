public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Bulk {
    public struct RulesSearchRequests: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public var rulesSearchRequests: Akamai.PropertyManager.Path.Bulk.RulesSearchRequests { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Bulk.RulesSearchRequests {
    public func create(
        _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.Create {
        try await self.contract.bulk.rulesSearchRequests.create(query, request).body
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.Create>
    {
        try await self.contract.bulk.rulesSearchRequests.create(query, request)
    }
}
