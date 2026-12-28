public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Property {
    public struct Activation: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
        package let activationId: String
    }
}

extension Akamai.PropertyManager.Path.Property {
    public func activation(_ activationId: String) -> Akamai.PropertyManager.Path.Property.Activation { .init(contract: contract, propertyId: propertyId, activationId: activationId) }
}

extension Akamai.PropertyManager.Path.Property.Activation {
    public func get(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyActivations {
        try await self.contract.properties.activations.get(
            propertyId: self.propertyId,
            activationId: self.activationId,
            AkamaiPropertyManagerContracts.API.Properties.Activations.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        ).body
    }

    public func delete(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyActivations {
        try await self.contract.properties.activations.delete(
            propertyId: self.propertyId,
            activationId: self.activationId,
            AkamaiPropertyManagerContracts.API.Properties.Activations.Request.DeleteQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func getReply(
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.GetHeaders, Akamai.PropertyManager.PropertyActivations> {
        try await self.contract.properties.activations.get(
            propertyId: self.propertyId,
            activationId: self.activationId,
            AkamaiPropertyManagerContracts.API.Properties.Activations.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
