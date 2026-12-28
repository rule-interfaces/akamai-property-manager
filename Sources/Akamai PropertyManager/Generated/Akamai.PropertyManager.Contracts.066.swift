public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct CustomOverrides: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var customOverrides: Akamai.PropertyManager.Path.CustomOverrides { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.CustomOverrides {
    public func list(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CustomOverrides {
        try await self.contract.customOverrides.list(AkamaiPropertyManagerContracts.API.CustomOverrides.Request.ListQuery(accountSwitchKey: accountSwitchKey))
    }
}
