public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Include {
    public struct Parents: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
    }
}

extension Akamai.PropertyManager.Path.Include {
    public var parents: Akamai.PropertyManager.Path.Include.Parents { .init(contract: contract, includeId: includeId) }
}

extension Akamai.PropertyManager.Path.Include.Parents {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Properties {
        try await self.contract.includes.parents.list(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Parents.Request.ListQuery(offset: offset, limit: limit, contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
