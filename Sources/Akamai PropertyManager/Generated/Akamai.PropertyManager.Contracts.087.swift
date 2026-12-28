public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Search {
    public struct FindByValue: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Search {
    public var findByValue: Akamai.PropertyManager.Path.Search.FindByValue { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Search.FindByValue {
    public func find(
        _ query: AkamaiPropertyManagerContracts.API.Search.FindByValue.Request.FindQuery,
        _ request: AkamaiPropertyManagerContracts.API.Search.FindByValue.Request.Find
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.SearchResults {
        try await self.contract.search.findByValue.find(query, request)
    }
}
