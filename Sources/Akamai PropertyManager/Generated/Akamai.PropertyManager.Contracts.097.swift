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
        createFromVersion: Int64,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        createFromVersionEtag: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.Create {
        try await self.contract.includes.versions.create(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Includes.Versions.Request.Create(createFromVersion: createFromVersion, createFromVersionEtag: createFromVersionEtag)
        ).body
    }

    public func createReply(
        createFromVersion: Int64,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        createFromVersionEtag: String? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.Create>
    {
        try await self.contract.includes.versions.create(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Includes.Versions.Request.Create(createFromVersion: createFromVersion, createFromVersionEtag: createFromVersionEtag)
        )
    }
}
