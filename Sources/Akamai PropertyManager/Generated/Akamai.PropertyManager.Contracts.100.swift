public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Include {
    public struct Version: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
        package let includeVersion: Int64
    }
}

extension Akamai.PropertyManager.Path.Include {
    public func version(_ includeVersion: Int64) -> Akamai.PropertyManager.Path.Include.Version { .init(contract: contract, includeId: includeId, includeVersion: includeVersion) }
}

extension Akamai.PropertyManager.Path.Include.Version {
    public func get(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeVersions {
        try await self.contract.includes.versions.get(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        ).body
    }

    public func getReply(
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.GetHeaders, Akamai.PropertyManager.IncludeVersions> {
        try await self.contract.includes.versions.get(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
