public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path {
    public struct Edgehostnames: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var edgehostnames: Akamai.PropertyManager.Path.Edgehostnames { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Edgehostnames {
    public func list(
        contractId: String,
        groupId: String,
        options: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.EdgeHostnames {
        try await self.contract.edgehostnames.list(
            AkamaiPropertyManagerContracts.API.Edgehostnames.Request.ListQuery(contractId: contractId, groupId: groupId, options: options, accountSwitchKey: accountSwitchKey)
        ).body
    }

    public func create(
        _ query: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.Create {
        try await self.contract.edgehostnames.create(query, request).body
    }

    public func listReply(
        contractId: String,
        groupId: String,
        options: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.ListHeaders, Akamai.PropertyManager.EdgeHostnames> {
        try await self.contract.edgehostnames.list(
            AkamaiPropertyManagerContracts.API.Edgehostnames.Request.ListQuery(contractId: contractId, groupId: groupId, options: options, accountSwitchKey: accountSwitchKey)
        )
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.Create>
    {
        try await self.contract.edgehostnames.create(query, request)
    }
}
