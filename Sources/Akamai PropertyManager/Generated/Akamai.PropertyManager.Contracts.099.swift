public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Include {
    public struct Activation: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
        package let activationId: String
    }
}

extension Akamai.PropertyManager.Path.Include {
    public func activation(_ activationId: String) -> Akamai.PropertyManager.Path.Include.Activation { .init(contract: contract, includeId: includeId, activationId: activationId) }
}

extension Akamai.PropertyManager.Path.Include.Activation {
    public func get(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeActivations {
        try await self.contract.includes.activations.get(
            includeId: self.includeId,
            activationId: self.activationId,
            AkamaiPropertyManagerContracts.API.Includes.Activations.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        ).body
    }

    public func delete(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeActivations {
        try await self.contract.includes.activations.delete(
            includeId: self.includeId,
            activationId: self.activationId,
            AkamaiPropertyManagerContracts.API.Includes.Activations.Request.DeleteQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func getReply(
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Activations.Reply.GetHeaders, Akamai.PropertyManager.IncludeActivations> {
        try await self.contract.includes.activations.get(
            includeId: self.includeId,
            activationId: self.activationId,
            AkamaiPropertyManagerContracts.API.Includes.Activations.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
