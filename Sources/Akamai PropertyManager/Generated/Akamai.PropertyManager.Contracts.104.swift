public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Product: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let productId: String
    }
}

extension Akamai.PropertyManager.Path {
    public func product(_ productId: String) -> Akamai.PropertyManager.Path.Product { .init(contract: contract, productId: productId) }
}
