public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Include.Version {
    public struct Rules: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let includeId: String
        package let includeVersion: Int64
    }
}

extension Akamai.PropertyManager.Path.Include.Version {
    public var rules: Akamai.PropertyManager.Path.Include.Version.Rules { .init(contract: contract, includeId: includeId, includeVersion: includeVersion) }
}

extension Akamai.PropertyManager.Path.Include.Version.Rules {
    public func get(
        contractId: String? = nil,
        groupId: String? = nil,
        validateRules: Bool? = nil,
        validateMode: AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.GetQuery.ValidateMode? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeRules {
        try await self.contract.includes.versions.rules.get(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.GetQuery(
                contractId: contractId,
                groupId: groupId,
                validateRules: validateRules,
                validateMode: validateMode,
                accountSwitchKey: accountSwitchKey
            )
        ).body
    }

    public func replace(
        rules: Akamai.PropertyManager.Rule,
        ifMatch: String,
        contractId: String? = nil,
        groupId: String? = nil,
        validateRules: Bool? = nil,
        validateMode: AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.ReplaceQuery.ValidateMode? = nil,
        dryRun: Bool? = nil,
        accountSwitchKey: String? = nil,
        comments: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeRules {
        try await self.contract.includes.versions.rules.replace(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.ReplaceQuery(
                contractId: contractId,
                groupId: groupId,
                validateRules: validateRules,
                validateMode: validateMode,
                dryRun: dryRun,
                accountSwitchKey: accountSwitchKey
            ),
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.ReplaceHeaders(ifMatch: ifMatch),
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.Replace(rules: rules, comments: comments)
        ).body
    }

    public func update(
        _ query: AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.UpdateQuery,
        _ headers: AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.UpdateHeaders,
        _ request: [Akamai.PropertyManager.PatchOperation]
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeRules {
        try await self.contract.includes.versions.rules.update(includeId: self.includeId, includeVersion: self.includeVersion, query, headers, request).body
    }

    public func head(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) {
        _ = try await self.contract.includes.versions.rules.head(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.HeadQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func getReply(
        contractId: String? = nil,
        groupId: String? = nil,
        validateRules: Bool? = nil,
        validateMode: AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.GetQuery.ValidateMode? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Reply.GetHeaders, Akamai.PropertyManager.IncludeRules> {
        try await self.contract.includes.versions.rules.get(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.GetQuery(
                contractId: contractId,
                groupId: groupId,
                validateRules: validateRules,
                validateMode: validateMode,
                accountSwitchKey: accountSwitchKey
            )
        )
    }

    public func replaceReply(
        rules: Akamai.PropertyManager.Rule,
        ifMatch: String,
        contractId: String? = nil,
        groupId: String? = nil,
        validateRules: Bool? = nil,
        validateMode: AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.ReplaceQuery.ValidateMode? = nil,
        dryRun: Bool? = nil,
        accountSwitchKey: String? = nil,
        comments: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Reply.ReplaceHeaders, Akamai.PropertyManager.IncludeRules> {
        try await self.contract.includes.versions.rules.replace(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.ReplaceQuery(
                contractId: contractId,
                groupId: groupId,
                validateRules: validateRules,
                validateMode: validateMode,
                dryRun: dryRun,
                accountSwitchKey: accountSwitchKey
            ),
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.ReplaceHeaders(ifMatch: ifMatch),
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.Replace(rules: rules, comments: comments)
        )
    }

    public func updateReply(
        _ query: AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.UpdateQuery,
        _ headers: AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.UpdateHeaders,
        _ request: [Akamai.PropertyManager.PatchOperation]
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Reply.UpdateHeaders, Akamai.PropertyManager.IncludeRules> {
        try await self.contract.includes.versions.rules.update(includeId: self.includeId, includeVersion: self.includeVersion, query, headers, request)
    }

    public func headReply(
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Reply.HeadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.includes.versions.rules.head(
            includeId: self.includeId,
            includeVersion: self.includeVersion,
            AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Request.HeadQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }
}
