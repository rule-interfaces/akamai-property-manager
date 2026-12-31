public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path {
    public struct Includes: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var includes: Akamai.PropertyManager.Path.Includes { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Includes {
    public func list(
        contractId: String,
        groupId: String,
        modifiedSince: String? = nil,
        modifiedNetwork: AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery.ModifiedNetwork? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Includes {
        try await self.contract.includes.list(
            AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery(
                contractId: contractId,
                groupId: groupId,
                modifiedSince: modifiedSince,
                modifiedNetwork: modifiedNetwork,
                accountSwitchKey: accountSwitchKey
            )
        )
    }

    public func create(
        contractId: String,
        groupId: String,
        includeName: String,
        includeType: AkamaiPropertyManagerContracts.API.Includes.Request.Create.IncludeType,
        productId: String,
        accountSwitchKey: String? = nil,
        cloneFrom: AkamaiPropertyManagerContracts.API.Includes.Request.Create.CloneFrom? = nil,
        ruleFormat: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Includes.Reply.Create {
        try await self.contract.includes.create(
            AkamaiPropertyManagerContracts.API.Includes.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Includes.Request.Create(includeName: includeName, includeType: includeType, productId: productId, cloneFrom: cloneFrom, ruleFormat: ruleFormat)
        ).body
    }

    public func createReply(
        contractId: String,
        groupId: String,
        includeName: String,
        includeType: AkamaiPropertyManagerContracts.API.Includes.Request.Create.IncludeType,
        productId: String,
        accountSwitchKey: String? = nil,
        cloneFrom: AkamaiPropertyManagerContracts.API.Includes.Request.Create.CloneFrom? = nil,
        ruleFormat: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Includes.Reply.Create> {
        try await self.contract.includes.create(
            AkamaiPropertyManagerContracts.API.Includes.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Includes.Request.Create(includeName: includeName, includeType: includeType, productId: productId, cloneFrom: cloneFrom, ruleFormat: ruleFormat)
        )
    }
}
