public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Includes.ValidationResultsStep {
    public struct Property: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let activationId: String
        package let propertyId: String
    }
}

extension Akamai.PropertyManager.Path.Includes.ValidationResultsStep {
    public func property(_ propertyId: String) -> Akamai.PropertyManager.Path.Includes.ValidationResultsStep.Property { .init(contract: contract, activationId: activationId, propertyId: propertyId) }
}
