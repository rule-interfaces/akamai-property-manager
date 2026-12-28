public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Property {
    public struct Activations: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
    }
}

extension Akamai.PropertyManager.Path.Property {
    public var activations: Akamai.PropertyManager.Path.Property.Activations { .init(contract: contract, propertyId: propertyId) }
}

extension Akamai.PropertyManager.Path.Property.Activations {
    public func list(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyActivations {
        try await self.contract.properties.activations.list(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Activations.Request.ListQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func create(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.Create {
        try await self.contract.properties.activations.create(propertyId: self.propertyId, query, request).body
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.Create>
    {
        try await self.contract.properties.activations.create(propertyId: self.propertyId, query, request)
    }
}
