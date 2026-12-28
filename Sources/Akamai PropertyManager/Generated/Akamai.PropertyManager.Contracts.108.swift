public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Property {
    public struct HostnameActivations: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
    }
}

extension Akamai.PropertyManager.Path.Property {
    public var hostnameActivations: Akamai.PropertyManager.Path.Property.HostnameActivations { .init(contract: contract, propertyId: propertyId) }
}

extension Akamai.PropertyManager.Path.Property.HostnameActivations {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameActivations {
        try await self.contract.properties.hostnameActivations.list(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.ListQuery(
                offset: offset,
                limit: limit,
                contractId: contractId,
                groupId: groupId,
                accountSwitchKey: accountSwitchKey
            )
        )
    }
}
