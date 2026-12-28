public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Include: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
    }
}

extension Akamai.PropertyManager.Path {
    public func include(_ includeId: String) -> Akamai.PropertyManager.Path.Include { .init(contract: contract, includeId: includeId) }
}

extension Akamai.PropertyManager.Path.Include {
    public func get(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Includes {
        try await self.contract.includes.get(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func delete(
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Includes.Reply.Delete {
        try await self.contract.includes.delete(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Request.DeleteQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
