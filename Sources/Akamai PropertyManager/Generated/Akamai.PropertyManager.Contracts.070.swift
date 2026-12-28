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
    public func create(
        _ query: AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request.CreateQuery,
        _ request: AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request.Create
    ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CertificateChallenges {
        try await self.contract.hostnames.certificateChallenges.create(query, request)
    }
}
