public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Schemas {
    public struct Products: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Schemas {
    public var products: Akamai.PropertyManager.Path.Schemas.Products { .init(contract: contract) }
}
