public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct ClientSettings: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var clientSettings: Akamai.PropertyManager.Path.ClientSettings { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.ClientSettings {
    public func get(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.ClientSettings {
        try await self.contract.clientSettings.get(AkamaiPropertyManagerContracts.API.ClientSettings.Request.GetQuery(accountSwitchKey: accountSwitchKey))
    }

    public func replace(
        _ query: AkamaiPropertyManagerContracts.API.ClientSettings.Request.ReplaceQuery,
        _ request: AkamaiPropertyManagerContracts.API.ClientSettings.Request.Replace
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.ClientSettings {
        try await self.contract.clientSettings.replace(query, request)
    }
}
