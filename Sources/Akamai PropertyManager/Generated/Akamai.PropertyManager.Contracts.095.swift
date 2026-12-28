public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Include {
    public struct Activations: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
    }
}

extension Akamai.PropertyManager.Path.Include {
    public var activations: Akamai.PropertyManager.Path.Include.Activations { .init(contract: contract, includeId: includeId) }
}

extension Akamai.PropertyManager.Path.Include.Activations {
    public func list(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeActivations {
        try await self.contract.includes.activations.list(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Activations.Request.ListQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func create(
        _ query: AkamaiPropertyManagerContracts.API.Includes.Activations.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Includes.Activations.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Includes.Activations.Reply.Create {
        try await self.contract.includes.activations.create(includeId: self.includeId, query, request).body
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Includes.Activations.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Includes.Activations.Request.Create
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Activations.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Includes.Activations.Reply.Create>
    {
        try await self.contract.includes.activations.create(includeId: self.includeId, query, request)
    }
}
