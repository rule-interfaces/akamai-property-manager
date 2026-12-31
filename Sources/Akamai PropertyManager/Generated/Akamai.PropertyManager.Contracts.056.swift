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
        bulkSearchQuery: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.BulkSearchQuery,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        propertyType: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.PropertyType? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.Create {
        try await self.contract.bulk.rulesSearchRequests.create(
            AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create(bulkSearchQuery: bulkSearchQuery, propertyType: propertyType)
        ).body
    }

    public func createReply(
        bulkSearchQuery: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.BulkSearchQuery,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        propertyType: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.PropertyType? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.Create>
    {
        try await self.contract.bulk.rulesSearchRequests.create(
            AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create(bulkSearchQuery: bulkSearchQuery, propertyType: propertyType)
        )
    }
}
