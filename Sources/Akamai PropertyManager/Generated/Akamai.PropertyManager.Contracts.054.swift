public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Bulk {
    public struct PropertyVersionCreations: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public var propertyVersionCreations: Akamai.PropertyManager.Path.Bulk.PropertyVersionCreations { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Bulk.PropertyVersionCreations {
    public func create(
        createPropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.Create.CreatePropertyVersions],
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.Create {
        try await self.contract.bulk.propertyVersionCreations.create(
            AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.Create(createPropertyVersions: createPropertyVersions)
        ).body
    }

    public func createReply(
        createPropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.Create.CreatePropertyVersions],
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.Create>
    {
        try await self.contract.bulk.propertyVersionCreations.create(
            AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.Create(createPropertyVersions: createPropertyVersions)
        )
    }
}
