public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Hostnames {
    public struct CertificateChallenges: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
    }
}

extension Akamai.PropertyManager.Path.Hostnames {
    public var certificateChallenges: Akamai.PropertyManager.Path.Hostnames.CertificateChallenges { .init(contract: contract) }
}

extension Akamai.PropertyManager.Path.Hostnames.CertificateChallenges {
    public func create(cnamesFrom: [String], accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CertificateChallenges {
        try await self.contract.hostnames.certificateChallenges.create(
            AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request.CreateQuery(accountSwitchKey: accountSwitchKey),
            AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request.Create(cnamesFrom: cnamesFrom)
        )
    }
}
