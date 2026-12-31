public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path {
    public struct Cpcodes: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var cpcodes: Akamai.PropertyManager.Path.Cpcodes { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Cpcodes {
    public func list(contractId: String, groupId: String, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CPCodes {
        try await self.contract.cpcodes.list(AkamaiPropertyManagerContracts.API.Cpcodes.Request.ListQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey))
    }

    public func create(
        contractId: String,
        groupId: String,
        cpcodeName: String,
        productId: String,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Cpcodes.Reply.Create {
        try await self.contract.cpcodes.create(
            AkamaiPropertyManagerContracts.API.Cpcodes.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Cpcodes.Request.Create(cpcodeName: cpcodeName, productId: productId)
        ).body
    }

    public func createReply(
        contractId: String,
        groupId: String,
        cpcodeName: String,
        productId: String,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Cpcodes.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Cpcodes.Reply.Create> {
        try await self.contract.cpcodes.create(
            AkamaiPropertyManagerContracts.API.Cpcodes.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Cpcodes.Request.Create(cpcodeName: cpcodeName, productId: productId)
        )
    }
}
