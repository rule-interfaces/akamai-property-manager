public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct RuleFormats: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var ruleFormats: Akamai.PropertyManager.Path.RuleFormats { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.RuleFormats {
    public func list(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.RuleFormats {
        try await self.contract.ruleFormats.list(AkamaiPropertyManagerContracts.API.RuleFormats.Request.ListQuery(accountSwitchKey: accountSwitchKey))
    }
}
