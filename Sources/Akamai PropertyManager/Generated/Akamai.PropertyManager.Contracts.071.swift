public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path {
    public struct Includes: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var includes: Akamai.PropertyManager.Path.Includes { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Includes {
    public func list(
        contractId: String,
        groupId: String,
        modifiedSince: String? = nil,
        modifiedNetwork: AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery.ModifiedNetwork? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Includes {
        try await self.contract.includes.list(
            AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery(
                contractId: contractId,
                groupId: groupId,
                modifiedSince: modifiedSince,
                modifiedNetwork: modifiedNetwork,
                accountSwitchKey: accountSwitchKey
            )
        )
    }

    public func create(
        _ query: AkamaiPropertyManagerContracts.API.Includes.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Includes.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Includes.Reply.Create {
        try await self.contract.includes.create(query, request).body
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Includes.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Includes.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Includes.Reply.Create> {
        try await self.contract.includes.create(query, request)
    }
}
