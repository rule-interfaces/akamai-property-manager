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
        _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Properties.Versions.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Properties.Versions.Reply.Create {
        try await self.contract.properties.versions.create(propertyId: self.propertyId, query, request).body
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Properties.Versions.Request.Create
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Properties.Versions.Reply.Create>
    {
        try await self.contract.properties.versions.create(propertyId: self.propertyId, query, request)
    }
}
