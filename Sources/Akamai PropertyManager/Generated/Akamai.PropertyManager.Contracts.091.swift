public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Edgehostname: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let edgeHostnameId: String
    }
}

extension Akamai.PropertyManager.Path {
    public func edgehostname(_ edgeHostnameId: String) -> Akamai.PropertyManager.Path.Edgehostname { .init(contract: contract, edgeHostnameId: edgeHostnameId) }
}

extension Akamai.PropertyManager.Path.Edgehostname {
    public func get(contractId: String, groupId: String, options: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.EdgeHostnames {
        try await self.contract.edgehostnames.get(
            edgeHostnameId: self.edgeHostnameId,
            AkamaiPropertyManagerContracts.API.Edgehostnames.Request.GetQuery(contractId: contractId, groupId: groupId, options: options, accountSwitchKey: accountSwitchKey)
        )
    }
}
