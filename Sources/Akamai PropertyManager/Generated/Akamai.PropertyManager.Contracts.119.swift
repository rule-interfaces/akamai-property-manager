public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Property.Version {
    public struct Includes: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
        package let propertyVersion: Int64
    }
}

extension Akamai.PropertyManager.Path.Property.Version {
    public var includes: Akamai.PropertyManager.Path.Property.Version.Includes { .init(contract: contract, propertyId: propertyId, propertyVersion: propertyVersion) }
}

extension Akamai.PropertyManager.Path.Property.Version.Includes {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.VersionIncludes {
        try await self.contract.properties.versions.includes.list(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Includes.Request.ListQuery(
                offset: offset,
                limit: limit,
                contractId: contractId,
                groupId: groupId,
                accountSwitchKey: accountSwitchKey
            )
        )
    }
}
