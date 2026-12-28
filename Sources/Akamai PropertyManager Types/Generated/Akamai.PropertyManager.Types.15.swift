import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateChallenges: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var hostnames: Akamai.PropertyManager.CertificateChallenges.Hostnames?

        public init(accountId: String? = nil, hostnames: Akamai.PropertyManager.CertificateChallenges.Hostnames? = nil) {
            self.accountId = accountId
            self.hostnames = hostnames
        }
    }
}

extension Akamai.PropertyManager.CertificateChallenges {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hostnames: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.CertificateChallenge]?

        public init(items: [Akamai.PropertyManager.CertificateChallenge]? = nil) {
            self.items = items
        }
    }
}
