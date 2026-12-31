public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Bulk {
    public struct RulesSearchRequestsSynch: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public var rulesSearchRequestsSynch: Akamai.PropertyManager.Path.Bulk.RulesSearchRequestsSynch { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Bulk.RulesSearchRequestsSynch {
    public func create(
        bulkSearchQuery: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.BulkSearchQuery,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        propertyType: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.PropertyType? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkSearch {
        try await self.contract.bulk.rulesSearchRequestsSynch.create(
            AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create(bulkSearchQuery: bulkSearchQuery, propertyType: propertyType)
        )
    }
}
