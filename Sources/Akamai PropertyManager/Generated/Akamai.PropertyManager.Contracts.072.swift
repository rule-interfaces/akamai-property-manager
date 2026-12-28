public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Includes {
    public struct ValidationResults: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Includes {
    public var validationResults: Akamai.PropertyManager.Path.Includes.ValidationResults { .init(contract: contract) }
}
