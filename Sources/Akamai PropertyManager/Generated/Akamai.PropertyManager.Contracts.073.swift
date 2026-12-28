public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Includes {
    public struct ValidationResultsStep: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let activationId: String
    }
}

extension Akamai.PropertyManager.Path.Includes {
    public func validationResults(_ activationId: String) -> Akamai.PropertyManager.Path.Includes.ValidationResultsStep { .init(contract: contract, activationId: activationId) }
}
