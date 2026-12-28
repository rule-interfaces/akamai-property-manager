public import Akamai_PropertyManager_Types
public import JSON

extension Akamai.PropertyManager.Path.Schemas {
    public struct RequestStep: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let filename: String
    }
}

extension Akamai.PropertyManager.Path.Schemas {
    public func request(_ filename: String) -> Akamai.PropertyManager.Path.Schemas.RequestStep { .init(contract: contract, filename: filename) }
}

extension Akamai.PropertyManager.Path.Schemas.RequestStep {
    public func get(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> JSON {
        try await self.contract.schemas.request.get(filename: self.filename, AkamaiPropertyManagerContracts.API.Schemas.Request.Request.GetQuery(accountSwitchKey: accountSwitchKey))
    }
}
