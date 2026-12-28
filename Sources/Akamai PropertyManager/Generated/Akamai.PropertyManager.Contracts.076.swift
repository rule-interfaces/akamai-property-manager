public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Includes.ValidationResultsStep.Property {
    public struct Versions: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let activationId: String
        package let propertyId: String
    }
}

extension Akamai.PropertyManager.Path.Includes.ValidationResultsStep.Property {
    public var versions: Akamai.PropertyManager.Path.Includes.ValidationResultsStep.Property.Versions { .init(contract: contract, activationId: activationId, propertyId: propertyId) }
}
