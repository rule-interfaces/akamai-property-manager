public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Include {
    public struct Versions: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
    }
}

extension Akamai.PropertyManager.Path.Include {
    public var versions: Akamai.PropertyManager.Path.Include.Versions { .init(contract: contract, includeId: includeId) }
}

extension Akamai.PropertyManager.Path.Include.Versions {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeVersions {
        try await self.contract.includes.versions.list(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Request.ListQuery(offset: offset, limit: limit, contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func create(
        _ query: AkamaiPropertyManagerContracts.API.Includes.Versions.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Includes.Versions.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.Create {
        try await self.contract.includes.versions.create(includeId: self.includeId, query, request).body
    }

    public func createReply(
        _ query: AkamaiPropertyManagerContracts.API.Includes.Versions.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Includes.Versions.Request.Create
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.Create>
    {
        try await self.contract.includes.versions.create(includeId: self.includeId, query, request)
    }
}
