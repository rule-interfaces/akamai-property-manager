public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Build: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var build: Akamai.PropertyManager.Path.Build { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Build {
    public func get(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Build {
        try await self.contract.build.get(AkamaiPropertyManagerContracts.API.Build.Request.GetQuery(accountSwitchKey: accountSwitchKey))
    }
}
