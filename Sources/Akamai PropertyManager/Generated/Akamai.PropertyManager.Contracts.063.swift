public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Contracts: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var contracts: Akamai.PropertyManager.Path.Contracts { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Contracts {
    public func list(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Contracts {
        try await self.contract.contracts.list(AkamaiPropertyManagerContracts.API.Contracts.Request.ListQuery(accountSwitchKey: accountSwitchKey))
    }
}
