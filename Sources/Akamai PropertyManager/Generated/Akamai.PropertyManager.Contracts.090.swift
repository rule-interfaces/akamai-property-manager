public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct CustomOverride: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let overrideId: String
    }
}

extension Akamai.PropertyManager.Path {
    public func customOverride(_ overrideId: String) -> Akamai.PropertyManager.Path.CustomOverride { .init(contract: contract, overrideId: overrideId) }
}

extension Akamai.PropertyManager.Path.CustomOverride {
    public func get(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CustomOverrides {
        try await self.contract.customOverrides.get(overrideId: self.overrideId, AkamaiPropertyManagerContracts.API.CustomOverrides.Request.GetQuery(accountSwitchKey: accountSwitchKey))
    }
}
