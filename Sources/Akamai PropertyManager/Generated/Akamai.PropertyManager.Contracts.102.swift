public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Include.Version {
    public struct AvailableCriteria: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
        package let includeVersion: Int64
    }
}

extension Akamai.PropertyManager.Path.Include.Version {
    public var availableCriteria: Akamai.PropertyManager.Path.Include.Version.AvailableCriteria { .init(contract: contract, includeId: includeId, includeVersion: includeVersion) }
}

extension Akamai.PropertyManager.Path.Include.Version.AvailableCriteria {
    public func list(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.AvailableCriteria {
        try await self.contract.includes.versions.availableCriteria.list(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableCriteria.Request.ListQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
