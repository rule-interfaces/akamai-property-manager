public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Property {
    public struct Versions: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
    }
}

extension Akamai.PropertyManager.Path.Property {
    public var versions: Akamai.PropertyManager.Path.Property.Versions { .init(contract: contract, propertyId: propertyId) }
}

extension Akamai.PropertyManager.Path.Property.Versions {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyVersions {
        try await self.contract.properties.versions.list(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Request.ListQuery(offset: offset, limit: limit, contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func create(
        createFromVersion: Int64,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        createFromVersionEtag: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Properties.Versions.Reply.Create {
        try await self.contract.properties.versions.create(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Properties.Versions.Request.Create(createFromVersion: createFromVersion, createFromVersionEtag: createFromVersionEtag)
        ).body
    }

    public func createReply(
        createFromVersion: Int64,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        createFromVersionEtag: String? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Properties.Versions.Reply.Create>
    {
        try await self.contract.properties.versions.create(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Properties.Versions.Request.Create(createFromVersion: createFromVersion, createFromVersionEtag: createFromVersionEtag)
        )
    }
}
