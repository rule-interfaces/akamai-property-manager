public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Property: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
    }
}

extension Akamai.PropertyManager.Path {
    public func property(_ propertyId: String) -> Akamai.PropertyManager.Path.Property { .init(contract: contract, propertyId: propertyId) }
}

extension Akamai.PropertyManager.Path.Property {
    public func get(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Properties {
        try await self.contract.properties.get(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func delete(
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Properties.Reply.Delete {
        try await self.contract.properties.delete(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Request.DeleteQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
