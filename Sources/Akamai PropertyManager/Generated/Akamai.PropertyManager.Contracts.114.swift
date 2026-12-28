public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path.Property {
    public struct HostnameActivation: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let propertyId: String
        package let hostnameActivationId: String
    }
}

extension Akamai.PropertyManager.Path.Property {
    public func hostnameActivation(_ hostnameActivationId: String) -> Akamai.PropertyManager.Path.Property.HostnameActivation {
        .init(contract: contract, propertyId: propertyId, hostnameActivationId: hostnameActivationId)
    }
}

extension Akamai.PropertyManager.Path.Property.HostnameActivation {
    public func get(
        contractId: String,
        groupId: String,
        includeHostnames: Bool? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameActivations {
        try await self.contract.properties.hostnameActivations.get(
            propertyId: self.propertyId,
            hostnameActivationId: self.hostnameActivationId,
            AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.GetQuery(
                contractId: contractId,
                groupId: groupId,
                includeHostnames: includeHostnames,
                accountSwitchKey: accountSwitchKey
            )
        ).body
    }

    public func delete(contractId: String, groupId: String, accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameActivations {
        try await self.contract.properties.hostnameActivations.delete(
            propertyId: self.propertyId,
            hostnameActivationId: self.hostnameActivationId,
            AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.DeleteQuery(contractId: contractId, groupId: groupId, accountSwitchKey: accountSwitchKey)
        )
    }

    public func getReply(
        contractId: String,
        groupId: String,
        includeHostnames: Bool? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Reply.GetHeaders, Akamai.PropertyManager.HostnameActivations>
    {
        try await self.contract.properties.hostnameActivations.get(
            propertyId: self.propertyId,
            hostnameActivationId: self.hostnameActivationId,
            AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.GetQuery(
                contractId: contractId,
                groupId: groupId,
                includeHostnames: includeHostnames,
                accountSwitchKey: accountSwitchKey
            )
        )
    }
}
