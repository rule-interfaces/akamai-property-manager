public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Property.Version {
    public struct Rules: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
        package let propertyVersion: Int64
    }
}

extension Akamai.PropertyManager.Path.Property.Version {
    public var rules: Akamai.PropertyManager.Path.Property.Version.Rules { .init(contract: contract, propertyId: propertyId, propertyVersion: propertyVersion) }
}

extension Akamai.PropertyManager.Path.Property.Version.Rules {
    public func get(
        contractId: String? = nil,
        groupId: String? = nil,
        validateRules: Bool? = nil,
        validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery.ValidateMode? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyRules {
        try await self.contract.properties.versions.rules.get(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery(
                contractId: contractId,
                groupId: groupId,
                validateRules: validateRules,
                validateMode: validateMode,
                accountSwitchKey: accountSwitchKey
            )
        ).body
    }

    public func replace(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceQuery,
        _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceHeaders,
        _ request: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.Replace
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyRules {
        try await self.contract.properties.versions.rules.replace(propertyId: self.propertyId, propertyVersion: self.propertyVersion, query, headers, request).body
    }

    public func update(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateQuery,
        _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateHeaders,
        _ request: [Akamai.PropertyManager.PatchOperation]
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyRules {
        try await self.contract.properties.versions.rules.update(propertyId: self.propertyId, propertyVersion: self.propertyVersion, query, headers, request).body
    }

    public func head(
        contractId: String? = nil,
        groupId: String? = nil,
        validateRules: Bool? = nil,
        validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery.ValidateMode? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) {
        _ = try await self.contract.properties.versions.rules.head(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery(
                contractId: contractId,
                groupId: groupId,
                validateRules: validateRules,
                validateMode: validateMode,
                accountSwitchKey: accountSwitchKey
            )
        )
    }

    public func getReply(
        contractId: String? = nil,
        groupId: String? = nil,
        validateRules: Bool? = nil,
        validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery.ValidateMode? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.GetHeaders, Akamai.PropertyManager.PropertyRules> {
        try await self.contract.properties.versions.rules.get(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery(
                contractId: contractId,
                groupId: groupId,
                validateRules: validateRules,
                validateMode: validateMode,
                accountSwitchKey: accountSwitchKey
            )
        )
    }

    public func replaceReply(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceQuery,
        _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceHeaders,
        _ request: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.Replace
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.ReplaceHeaders, Akamai.PropertyManager.PropertyRules> {
        try await self.contract.properties.versions.rules.replace(propertyId: self.propertyId, propertyVersion: self.propertyVersion, query, headers, request)
    }

    public func updateReply(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateQuery,
        _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateHeaders,
        _ request: [Akamai.PropertyManager.PatchOperation]
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.UpdateHeaders, Akamai.PropertyManager.PropertyRules> {
        try await self.contract.properties.versions.rules.update(propertyId: self.propertyId, propertyVersion: self.propertyVersion, query, headers, request)
    }

    public func headReply(
        contractId: String? = nil,
        groupId: String? = nil,
        validateRules: Bool? = nil,
        validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery.ValidateMode? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.HeadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.properties.versions.rules.head(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery(
                contractId: contractId,
                groupId: groupId,
                validateRules: validateRules,
                validateMode: validateMode,
                accountSwitchKey: accountSwitchKey
            )
        )
    }
}
