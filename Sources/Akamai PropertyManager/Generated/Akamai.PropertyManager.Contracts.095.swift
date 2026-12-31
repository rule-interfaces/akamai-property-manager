public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Include {
    public struct Activations: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
    }
}

extension Akamai.PropertyManager.Path.Include {
    public var activations: Akamai.PropertyManager.Path.Include.Activations { .init(contract: contract, includeId: includeId) }
}

extension Akamai.PropertyManager.Path.Include.Activations {
    public func list(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeActivations {
        try await self.contract.includes.activations.list(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Activations.Request.ListQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func create(
        includeVersion: Int64,
        network: AkamaiPropertyManagerContracts.API.Includes.Activations.Request.Create.Network,
        notifyEmails: [String],
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        acknowledgeAllWarnings: Bool? = nil,
        acknowledgeWarnings: [String]? = nil,
        activationType: AkamaiPropertyManagerContracts.API.Includes.Activations.Request.Create.ActivationType? = nil,
        delayValidations: Bool? = nil,
        ignoreHttpErrors: Bool? = nil,
        note: String? = nil,
        complianceRecord: Akamai.PropertyManager.ComplianceRecord? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Includes.Activations.Reply.Create {
        try await self.contract.includes.activations.create(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Activations.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Includes.Activations.Request.Create(
                includeVersion: includeVersion,
                network: network,
                notifyEmails: notifyEmails,
                acknowledgeAllWarnings: acknowledgeAllWarnings,
                acknowledgeWarnings: acknowledgeWarnings,
                activationType: activationType,
                delayValidations: delayValidations,
                ignoreHttpErrors: ignoreHttpErrors,
                note: note,
                complianceRecord: complianceRecord
            )
        ).body
    }

    public func createReply(
        includeVersion: Int64,
        network: AkamaiPropertyManagerContracts.API.Includes.Activations.Request.Create.Network,
        notifyEmails: [String],
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        acknowledgeAllWarnings: Bool? = nil,
        acknowledgeWarnings: [String]? = nil,
        activationType: AkamaiPropertyManagerContracts.API.Includes.Activations.Request.Create.ActivationType? = nil,
        delayValidations: Bool? = nil,
        ignoreHttpErrors: Bool? = nil,
        note: String? = nil,
        complianceRecord: Akamai.PropertyManager.ComplianceRecord? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Activations.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Includes.Activations.Reply.Create>
    {
        try await self.contract.includes.activations.create(
            includeId: self.includeId,
            AkamaiPropertyManagerContracts.API.Includes.Activations.Request.CreateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Includes.Activations.Request.Create(
                includeVersion: includeVersion,
                network: network,
                notifyEmails: notifyEmails,
                acknowledgeAllWarnings: acknowledgeAllWarnings,
                acknowledgeWarnings: acknowledgeWarnings,
                activationType: activationType,
                delayValidations: delayValidations,
                ignoreHttpErrors: ignoreHttpErrors,
                note: note,
                complianceRecord: complianceRecord
            )
        )
    }
}
