public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Bulk {
    public struct RulesPatchRequests: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public var rulesPatchRequests: Akamai.PropertyManager.Path.Bulk.RulesPatchRequests { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Bulk.RulesPatchRequests {
    public func create(
        _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.Create {
        try await self.contract.bulk.rulesPatchRequests.create(query, request).body
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.Create>
    {
        try await self.contract.bulk.rulesPatchRequests.create(query, request)
    }
}
