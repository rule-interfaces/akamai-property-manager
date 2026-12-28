public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Products: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var products: Akamai.PropertyManager.Path.Products { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Products {
    public func list(contractId: String, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Products {
        try await self.contract.products.list(AkamaiPropertyManagerContracts.API.Products.Request.ListQuery(contractId: contractId, accountSwitchKey: accountSwitchKey))
    }
}
