public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Bulk {
    public struct RulesPatchRequest: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let bulkPatchId: Int64
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public func rulesPatchRequest(_ bulkPatchId: Int64) -> Akamai.PropertyManager.Path.Bulk.RulesPatchRequest { .init(contract: contract, bulkPatchId: bulkPatchId) }
}

extension Akamai.PropertyManager.Path.Bulk.RulesPatchRequest {
    public func get(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkPatch {
        try await self.contract.bulk.rulesPatchRequests.get(
            bulkPatchId: self.bulkPatchId,
            AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
