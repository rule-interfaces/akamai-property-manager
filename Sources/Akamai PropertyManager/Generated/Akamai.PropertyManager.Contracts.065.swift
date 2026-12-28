public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct CustomBehaviors: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var customBehaviors: Akamai.PropertyManager.Path.CustomBehaviors { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.CustomBehaviors {
    public func list(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CustomBehaviors {
        try await self.contract.customBehaviors.list(AkamaiPropertyManagerContracts.API.CustomBehaviors.Request.ListQuery(accountSwitchKey: accountSwitchKey))
    }
}
