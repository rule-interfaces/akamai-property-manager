public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Bulk {
    public struct PropertyVersionCreation: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let bulkCreateId: Int64
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public func propertyVersionCreation(_ bulkCreateId: Int64) -> Akamai.PropertyManager.Path.Bulk.PropertyVersionCreation { .init(contract: contract, bulkCreateId: bulkCreateId) }
}

extension Akamai.PropertyManager.Path.Bulk.PropertyVersionCreation {
    public func get(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkVersionCreation {
        try await self.contract.bulk.propertyVersionCreations.get(
            bulkCreateId: self.bulkCreateId,
            AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
