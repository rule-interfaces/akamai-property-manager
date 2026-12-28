public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Bulk: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var bulk: Akamai.PropertyManager.Path.Bulk { .init(contract: contract) }
}
