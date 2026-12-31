public import Akamai_PropertyManager_Types
public import HTTP
public import HTTP_Router_Reply

extension Akamai.PropertyManager.Path {
    public struct Edgehostnames: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path {
    public var edgehostnames: Akamai.PropertyManager.Path.Edgehostnames { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Edgehostnames {
    public func list(
        contractId: String,
        groupId: String,
        options: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.EdgeHostnames {
        try await self.contract.edgehostnames.list(
            AkamaiPropertyManagerContracts.API.Edgehostnames.Request.ListQuery(contractId: contractId, groupId: groupId, options: options, accountSwitchKey: accountSwitchKey)
        ).body
    }

    public func create(
        contractId: String,
        groupId: String,
        domainPrefix: String,
        domainSuffix: String,
        ipVersionBehavior: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.IpVersionBehavior,
        productId: String,
        options: String? = nil,
        accountSwitchKey: String? = nil,
        certEnrollmentId: Int64? = nil,
        secure: Bool? = nil,
        secureNetwork: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.SecureNetwork? = nil,
        slotNumber: Int64? = nil,
        useCases: [Akamai.PropertyManager.UseCase]? = nil,
        httpsServiceBinding: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.Create {
        try await self.contract.edgehostnames.create(
            AkamaiPropertyManagerContracts.API.Edgehostnames.Request.CreateQuery(contractId: contractId, groupId: groupId, options: options, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create(
                domainPrefix: domainPrefix,
                domainSuffix: domainSuffix,
                ipVersionBehavior: ipVersionBehavior,
                productId: productId,
                certEnrollmentId: certEnrollmentId,
                secure: secure,
                secureNetwork: secureNetwork,
                slotNumber: slotNumber,
                useCases: useCases,
                httpsServiceBinding: httpsServiceBinding
            )
        ).body
    }

    public func listReply(
        contractId: String,
        groupId: String,
        options: String? = nil,
        accountSwitchKey: String? = nil
    ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.ListHeaders, Akamai.PropertyManager.EdgeHostnames> {
        try await self.contract.edgehostnames.list(
            AkamaiPropertyManagerContracts.API.Edgehostnames.Request.ListQuery(contractId: contractId, groupId: groupId, options: options, accountSwitchKey: accountSwitchKey)
        )
    }

    public func createReply(
        contractId: String,
        groupId: String,
        domainPrefix: String,
        domainSuffix: String,
        ipVersionBehavior: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.IpVersionBehavior,
        productId: String,
        options: String? = nil,
        accountSwitchKey: String? = nil,
        certEnrollmentId: Int64? = nil,
        secure: Bool? = nil,
        secureNetwork: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.SecureNetwork? = nil,
        slotNumber: Int64? = nil,
        useCases: [Akamai.PropertyManager.UseCase]? = nil,
        httpsServiceBinding: String? = nil
    ) async throws(Akamai.PropertyManager.Failure)
        -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.Create>
    {
        try await self.contract.edgehostnames.create(
            AkamaiPropertyManagerContracts.API.Edgehostnames.Request.CreateQuery(contractId: contractId, groupId: groupId, options: options, accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create(
                domainPrefix: domainPrefix,
                domainSuffix: domainSuffix,
                ipVersionBehavior: ipVersionBehavior,
                productId: productId,
                certEnrollmentId: certEnrollmentId,
                secure: secure,
                secureNetwork: secureNetwork,
                slotNumber: slotNumber,
                useCases: useCases,
                httpsServiceBinding: httpsServiceBinding
            )
        )
    }
}
