public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct CustomBehavior: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let behaviorId: String
    }
}

extension Akamai.PropertyManager.Path {
    public func customBehavior(_ behaviorId: String) -> Akamai.PropertyManager.Path.CustomBehavior { .init(contract: contract, behaviorId: behaviorId) }
}

extension Akamai.PropertyManager.Path.CustomBehavior {
    public func get(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CustomBehaviors {
        try await self.contract.customBehaviors.get(behaviorId: self.behaviorId, AkamaiPropertyManagerContracts.API.CustomBehaviors.Request.GetQuery(accountSwitchKey: accountSwitchKey))
    }
}
