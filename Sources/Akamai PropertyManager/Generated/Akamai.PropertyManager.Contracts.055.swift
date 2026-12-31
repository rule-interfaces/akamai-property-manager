public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Bulk {
    public struct RulesPatchRequests: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Bulk {
    public var rulesPatchRequests: Akamai.PropertyManager.Path.Bulk.RulesPatchRequests { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Bulk.RulesPatchRequests {
    public func create(
        patchPropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create.PatchPropertyVersions],
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.Create {
        try await self.contract.bulk.rulesPatchRequests.create(
            AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create(patchPropertyVersions: patchPropertyVersions)
        ).body
    }

    public func createReply(
        patchPropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create.PatchPropertyVersions],
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.Create>
    {
        try await self.contract.bulk.rulesPatchRequests.create(
            AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create(patchPropertyVersions: patchPropertyVersions)
        )
    }
}
