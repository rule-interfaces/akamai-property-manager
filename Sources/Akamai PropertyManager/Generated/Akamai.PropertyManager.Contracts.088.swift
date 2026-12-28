public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Cpcode: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let cpcodeId: String
    }
}

extension Akamai.PropertyManager.Path {
    public func cpcode(_ cpcodeId: String) -> Akamai.PropertyManager.Path.Cpcode { .init(contract: contract, cpcodeId: cpcodeId) }
}

extension Akamai.PropertyManager.Path.Cpcode {
    public func get(contractId: String, groupId: String, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CPCodes {
        try await self.contract.cpcodes.get(
            cpcodeId: self.cpcodeId,
            AkamaiPropertyManagerContracts.API.Cpcodes.Request.GetQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
