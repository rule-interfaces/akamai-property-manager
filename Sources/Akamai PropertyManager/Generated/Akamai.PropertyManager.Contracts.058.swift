public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Bulk {
    public struct Activation: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let bulkActivationId: Int64
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public func activation(_ bulkActivationId: Int64) -> Akamai.PropertyManager.Path.Bulk.Activation { .init(contract: contract, bulkActivationId: bulkActivationId) }
}

extension Akamai.PropertyManager.Path.Bulk.Activation {
    public func get(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkActivation {
        try await self.contract.bulk.activations.get(
            bulkActivationId: self.bulkActivationId,
            AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
