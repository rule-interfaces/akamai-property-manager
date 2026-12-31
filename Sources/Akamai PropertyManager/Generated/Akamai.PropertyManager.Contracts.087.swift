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
        accountSwitchKey: String? = nil,
        edgeHostname: String? = nil,
        hostname: String? = nil,
        includeName: String? = nil,
        propertyName: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.SearchResults {
        try await self.contract.search.findByValue.find(
            AkamaiPropertyManagerContracts.API.Search.FindByValue.Request.FindQuery(accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Search.FindByValue.Request.Find(edgeHostname: edgeHostname, hostname: hostname, includeName: includeName, propertyName: propertyName)
        )
    }
}
