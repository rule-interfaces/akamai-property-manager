public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Includes.ValidationResultsStep.Property {
    public struct Version: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let activationId: String
        package let propertyId: String
        package let propertyVersion: Int64
    }
}

extension Akamai.PropertyManager.Path.Includes.ValidationResultsStep.Property {
    public func version(_ propertyVersion: Int64) -> Akamai.PropertyManager.Path.Includes.ValidationResultsStep.Property.Version {
        .init(contract: contract, activationId: activationId, propertyId: propertyId, propertyVersion: propertyVersion)
    }
}

extension Akamai.PropertyManager.Path.Includes.ValidationResultsStep.Property.Version {
    public func get(
        offset: Int64? = nil,
        limit: Int64? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeValidation {
        try await self.contract.includes.validationResults.properties.versions.get(
            activationId: self.activationId,
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions.Request.GetQuery(
                offset: offset,
                limit: limit,
                contractId: contractId,
                groupId: groupId,
                accountSwitchKey: accountSwitchKey
            )
        )
    }
}
