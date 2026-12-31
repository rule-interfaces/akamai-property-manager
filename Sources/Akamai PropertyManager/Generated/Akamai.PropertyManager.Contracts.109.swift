public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Property {
    public struct Hostnames: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
    }
}

extension Akamai.PropertyManager.Path.Property {
    public var hostnames: Akamai.PropertyManager.Path.Property.Hostnames { .init(contract: contract, propertyId: propertyId) }
}

extension Akamai.PropertyManager.Path.Property.Hostnames {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        sort: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery.Sort? = nil,
        hostname: String? = nil,
        cnameTo: String? = nil,
        network: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery.Network? = nil,
        includeCertStatus: Bool? = nil,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyHostnames {
        try await self.contract.properties.hostnames.list(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery(
                offset: offset,
                limit: limit,
                sort: sort,
                hostname: hostname,
                cnameTo: cnameTo,
                network: network,
                includeCertStatus: includeCertStatus,
                contractId: contractId,
                groupId: groupId,
                accountSwitchKey: accountSwitchKey
            )
        )
    }

    public func update(
        network: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Network,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        add: [AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add]? = nil,
        note: String? = nil,
        notifyEmails: [String]? = nil,
        remove: [String]? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameBucketChange {
        try await self.contract.properties.hostnames.update(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.UpdateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update(network: network, add: add, note: note, notifyEmails: notifyEmails, remove: remove)
        ).body
    }

    public func updateReply(
        network: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Network,
        contractId: String? = nil,
        groupId: String? = nil,
        accountSwitchKey: String? = nil,
        add: [AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add]? = nil,
        note: String? = nil,
        notifyEmails: [String]? = nil,
        remove: [String]? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Hostnames.Reply.UpdateHeaders, Akamai.PropertyManager.HostnameBucketChange> {
        try await self.contract.properties.hostnames.update(
            propertyId: self.propertyId,
            AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.UpdateQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update(network: network, add: add, note: note, notifyEmails: notifyEmails, remove: remove)
        )
    }
}
