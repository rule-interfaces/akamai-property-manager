public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Include.Version {
    public struct AvailableBehaviors: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
        package let includeVersion: Int64
    }
}

extension Akamai.PropertyManager.Path.Include.Version {
    public var availableBehaviors: Akamai.PropertyManager.Path.Include.Version.AvailableBehaviors { .init(contract: contract, includeId: includeId, includeVersion: includeVersion) }
}

extension Akamai.PropertyManager.Path.Include.Version.AvailableBehaviors {
    public func list(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.AvailableBehaviors {
        try await self.contract.includes.versions.availableBehaviors.list(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableBehaviors.Request.ListQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
