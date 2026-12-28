public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path {
    public struct Properties: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var properties: Akamai.PropertyManager.Path.Properties { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Properties {
    public func list(
        contractId: String,
        groupId: String,
        modifiedSince: String? = nil,
        modifiedNetwork: AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery.ModifiedNetwork? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Properties {
        try await self.contract.properties.list(
            AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery(
                contractId: contractId,
                groupId: groupId,
                modifiedSince: modifiedSince,
                modifiedNetwork: modifiedNetwork,
                accountSwitchKey: accountSwitchKey
            )
        ).body
    }

    public func create(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Properties.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Properties.Reply.Create {
        try await self.contract.properties.create(query, request).body
    }

    public func listReply(
        contractId: String,
        groupId: String,
        modifiedSince: String? = nil,
        modifiedNetwork: AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery.ModifiedNetwork? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Reply.ListHeaders, Akamai.PropertyManager.Properties> {
        try await self.contract.properties.list(
            AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery(
                contractId: contractId,
                groupId: groupId,
                modifiedSince: modifiedSince,
                modifiedNetwork: modifiedNetwork,
                accountSwitchKey: accountSwitchKey
            )
        )
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Properties.Request.Create
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Properties.Reply.Create>
    {
        try await self.contract.properties.create(query, request)
    }
}
