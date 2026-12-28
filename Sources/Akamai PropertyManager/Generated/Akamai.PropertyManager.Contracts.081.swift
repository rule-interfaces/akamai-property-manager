public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Schemas: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var schemas: Akamai.PropertyManager.Path.Schemas { .init(contract: contract) }
}
