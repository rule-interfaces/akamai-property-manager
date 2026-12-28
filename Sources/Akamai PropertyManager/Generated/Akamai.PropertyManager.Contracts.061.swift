public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Bulk {
    public struct RulesSearchRequest: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let bulkSearchId: Int64
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public func rulesSearchRequest(_ bulkSearchId: Int64) -> Akamai.PropertyManager.Path.Bulk.RulesSearchRequest { .init(contract: contract, bulkSearchId: bulkSearchId) }
}

extension Akamai.PropertyManager.Path.Bulk.RulesSearchRequest {
    public func get(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkSearch {
        try await self.contract.bulk.rulesSearchRequests.get(
            bulkSearchId: self.bulkSearchId,
            AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
