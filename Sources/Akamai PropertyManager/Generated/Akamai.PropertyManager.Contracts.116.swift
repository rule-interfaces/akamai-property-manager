public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Property.Version {
    public struct AvailableBehaviors: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
        package let propertyVersion: Int64
    }
}

extension Akamai.PropertyManager.Path.Property.Version {
    public var availableBehaviors: Akamai.PropertyManager.Path.Property.Version.AvailableBehaviors { .init(contract: contract, propertyId: propertyId, propertyVersion: propertyVersion) }
}

extension Akamai.PropertyManager.Path.Property.Version.AvailableBehaviors {
    public func list(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.AvailableBehaviors {
        try await self.contract.properties.versions.availableBehaviors.list(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors.Request.ListQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
