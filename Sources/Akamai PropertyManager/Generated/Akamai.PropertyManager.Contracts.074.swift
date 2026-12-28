public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Includes.ValidationResultsStep {
    public struct Properties: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let activationId: String
    }
}

extension Akamai.PropertyManager.Path.Includes.ValidationResultsStep {
    public var properties: Akamai.PropertyManager.Path.Includes.ValidationResultsStep.Properties { .init(contract: contract, activationId: activationId) }
}
