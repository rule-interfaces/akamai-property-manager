public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Include.Versions {
    public struct Latest: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
    }
}

extension Akamai.PropertyManager.Path.Include.Versions {
    public var latest: Akamai.PropertyManager.Path.Include.Versions.Latest { .init(contract: contract, includeId: includeId) }
}

extension Akamai.PropertyManager.Path.Include.Versions.Latest {
    public func get(
        activatedOn: AkamaiPropertyManagerContracts.API.Includes.Versions.Latest.Request.GetQuery.ActivatedOn? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeVersions? {
        try await self.contract.includes.versions.latest.get(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Latest.Request.GetQuery(activatedOn: activatedOn, contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        ).body
    }

    public func getReply(
        activatedOn: AkamaiPropertyManagerContracts.API.Includes.Versions.Latest.Request.GetQuery.ActivatedOn? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Latest.Reply.GetHeaders, Akamai.PropertyManager.IncludeVersions?> {
        try await self.contract.includes.versions.latest.get(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Latest.Request.GetQuery(activatedOn: activatedOn, contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
