public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Search: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var search: Akamai.PropertyManager.Path.Search { .init(contract: contract) }
}
