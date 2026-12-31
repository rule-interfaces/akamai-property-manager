public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Bulk {
    public struct Activations: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public var activations: Akamai.PropertyManager.Path.Bulk.Activations { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Bulk.Activations {
    public func create(
        activatePropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.ActivatePropertyVersions],
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        defaultActivationSettings: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.DefaultActivationSettings? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.Create {
        try await self.contract.bulk.activations.create(
            AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create(activatePropertyVersions: activatePropertyVersions, defaultActivationSettings: defaultActivationSettings)
        ).body
    }

    public func createReply(
        activatePropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.ActivatePropertyVersions],
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        defaultActivationSettings: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.DefaultActivationSettings? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.Create>
    {
        try await self.contract.bulk.activations.create(
            AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create(activatePropertyVersions: activatePropertyVersions, defaultActivationSettings: defaultActivationSettings)
        )
    }
}
