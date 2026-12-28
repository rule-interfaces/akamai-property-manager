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
        _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkSearch {
        try await self.contract.bulk.rulesSearchRequestsSynch.create(query, request)
    }
}
