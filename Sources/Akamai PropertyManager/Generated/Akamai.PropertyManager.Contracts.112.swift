public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Property.Versions {
    public struct Latest: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
    }
}

extension Akamai.PropertyManager.Path.Property.Versions {
    public var latest: Akamai.PropertyManager.Path.Property.Versions.Latest { .init(contract: contract, propertyId: propertyId) }
}

extension Akamai.PropertyManager.Path.Property.Versions.Latest {
    public func get(
        activatedOn: AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery.ActivatedOn? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyVersions? {
        try await self.contract.properties.versions.latest.get(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery(activatedOn: activatedOn, contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        ).body
    }

    public func getReply(
        activatedOn: AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery.ActivatedOn? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Reply.GetHeaders, Akamai.PropertyManager.PropertyVersions?> {
        try await self.contract.properties.versions.latest.get(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery(activatedOn: activatedOn, contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
