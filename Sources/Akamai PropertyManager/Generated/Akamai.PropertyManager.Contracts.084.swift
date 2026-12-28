public import Akamai_PropertyManager_Types
public import JSON

extension Akamai.PropertyManager.Path.Schemas {
    public struct RuleFormat: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let productId: String
        package let ruleFormat: String
    }
}

extension Akamai.PropertyManager.Path.Schemas {
    public func ruleFormat(_ productId: String, _ ruleFormat: String) -> Akamai.PropertyManager.Path.Schemas.RuleFormat { .init(contract: contract, productId: productId, ruleFormat: ruleFormat) }
}

extension Akamai.PropertyManager.Path.Schemas.RuleFormat {
    public func get(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> JSON {
        try await self.contract.schemas.products.get(
            productId: self.productId,
            ruleFormat: self.ruleFormat,
            AkamaiPropertyManagerContracts.API.Schemas.Products.Request.GetQuery(accountSwitchKey: accountSwitchKey)
        )
    }
}
