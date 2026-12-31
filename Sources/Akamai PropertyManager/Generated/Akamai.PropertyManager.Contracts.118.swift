public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Property.Version {
    public struct Hostnames: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
        package let propertyVersion: Int64
    }
}

extension Akamai.PropertyManager.Path.Property.Version {
    public var hostnames: Akamai.PropertyManager.Path.Property.Version.Hostnames { .init(contract: contract, propertyId: propertyId, propertyVersion: propertyVersion) }
}

extension Akamai.PropertyManager.Path.Property.Version.Hostnames {
    public func list(
        contractId: String? = nil,
        groupId: String? = nil,
        validateHostnames: Bool? = nil,
        includeCertStatus: Bool? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.VersionHostnames {
        try await self.contract.properties.versions.hostnames.list(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ListQuery(
                contractId: contractId,
                groupId: groupId,
                validateHostnames: validateHostnames,
                includeCertStatus: includeCertStatus,
                accountSwitchKey: accountSwitchKey
            )
        ).body
    }

    public func replace(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceQuery,
        _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceHeaders,
        _ request: [Akamai.PropertyManager.HostnameAssignment]
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.VersionHostnames {
        try await self.contract.properties.versions.hostnames.replace(propertyId: self.propertyId, propertyVersion: self.propertyVersion, query, headers, request).body
    }

    public func update(
        ifMatch: String,
        contractId: String? = nil,
        groupId: String? = nil,
        validateHostnames: Bool? = nil,
        includeCertStatus: Bool? = nil,
        accountSwitchKey: String? = nil,
        add: [Akamai.PropertyManager.HostnameAssignment]? = nil,
        remove: [String]? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.VersionHostnames {
        try await self.contract.properties.versions.hostnames.update(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateQuery(
                contractId: contractId,
                groupId: groupId,
                validateHostnames: validateHostnames,
                includeCertStatus: includeCertStatus,
                accountSwitchKey: accountSwitchKey
            ),
            AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateHeaders(ifMatch: ifMatch),
            AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.Update(add: add, remove: remove)
        ).body
    }

    public func listReply(
        contractId: String? = nil,
        groupId: String? = nil,
        validateHostnames: Bool? = nil,
        includeCertStatus: Bool? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ListHeaders, Akamai.PropertyManager.VersionHostnames> {
        try await self.contract.properties.versions.hostnames.list(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ListQuery(
                contractId: contractId,
                groupId: groupId,
                validateHostnames: validateHostnames,
                includeCertStatus: includeCertStatus,
                accountSwitchKey: accountSwitchKey
            )
        )
    }

    public func replaceReply(
        _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceQuery,
        _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceHeaders,
        _ request: [Akamai.PropertyManager.HostnameAssignment]
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ReplaceHeaders, Akamai.PropertyManager.VersionHostnames>
    {
        try await self.contract.properties.versions.hostnames.replace(propertyId: self.propertyId, propertyVersion: self.propertyVersion, query, headers, request)
    }

    public func updateReply(
        ifMatch: String,
        contractId: String? = nil,
        groupId: String? = nil,
        validateHostnames: Bool? = nil,
        includeCertStatus: Bool? = nil,
        accountSwitchKey: String? = nil,
        add: [Akamai.PropertyManager.HostnameAssignment]? = nil,
        remove: [String]? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.UpdateHeaders, Akamai.PropertyManager.VersionHostnames>
    {
        try await self.contract.properties.versions.hostnames.update(
            propertyId: self.propertyId,
            propertyVersion: self.propertyVersion,
            AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateQuery(
                contractId: contractId,
                groupId: groupId,
                validateHostnames: validateHostnames,
                includeCertStatus: includeCertStatus,
                accountSwitchKey: accountSwitchKey
            ),
            AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateHeaders(ifMatch: ifMatch),
            AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.Update(add: add, remove: remove)
        )
    }
}
