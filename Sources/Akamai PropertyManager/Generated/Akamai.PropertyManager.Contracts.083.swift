public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Schemas {
    public struct Request: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Schemas {
    public var request: Akamai.PropertyManager.Path.Schemas.Request { .init(contract: contract) }
}
