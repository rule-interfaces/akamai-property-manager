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
        _ query: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.Create {
        try await self.contract.bulk.activations.create(query, request).body
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.Create>
    {
        try await self.contract.bulk.activations.create(query, request)
    }
}
