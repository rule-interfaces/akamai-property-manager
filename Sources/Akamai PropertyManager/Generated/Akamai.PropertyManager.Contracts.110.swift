public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Property.Hostnames {
    public struct Diff: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
    }
}

extension Akamai.PropertyManager.Path.Property.Hostnames {
    public var diff: Akamai.PropertyManager.Path.Property.Hostnames.Diff { .init(contract: contract, propertyId: propertyId) }
}

extension Akamai.PropertyManager.Path.Property.Hostnames.Diff {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameDifferences {
        try await self.contract.properties.hostnames.diff.list(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff.Request.ListQuery(offset: offset, limit: limit, contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
