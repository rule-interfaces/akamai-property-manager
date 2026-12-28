public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Hostnames: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var hostnames: Akamai.PropertyManager.Path.Hostnames { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Hostnames {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        sort: AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery.Sort? = nil,
        hostname: String? = nil,
        cnameTo: String? = nil,
        network: AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery.Network? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.AccountHostnames {
        try await self.contract.hostnames.list(
            AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery(
                offset: offset,
                limit: limit,
                sort: sort,
                hostname: hostname,
                cnameTo: cnameTo,
                network: network,
                contractId: contractId,
                groupId: groupId,
                accountSwitchKey: accountSwitchKey
            )
        )
    }
}
