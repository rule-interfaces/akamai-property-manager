public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Groups: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var groups: Akamai.PropertyManager.Path.Groups { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Groups {
    public func list(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Groups {
        try await self.contract.groups.list(AkamaiPropertyManagerContracts.API.Groups.Request.ListQuery(accountSwitchKey: accountSwitchKey))
    }
}
