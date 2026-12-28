public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Product {
    public struct MappingUseCases: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let productId: String
    }
}

extension Akamai.PropertyManager.Path.Product {
    public var mappingUseCases: Akamai.PropertyManager.Path.Product.MappingUseCases { .init(contract: contract, productId: productId) }
}

extension Akamai.PropertyManager.Path.Product.MappingUseCases {
    public func list(contractId: String, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.ProductUseCases {
        try await self.contract.products.mappingUseCases.list(
            productId: self.productId,
            AkamaiPropertyManagerContracts.API.Products.MappingUseCases.Request.ListQuery(contractId: contractId, accountSwitchKey: accountSwitchKey)
        )
    }
}
