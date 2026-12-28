import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatePairLinks: Hashable, Sendable, JSON.Coded {
        @Named("rsaCertId")
        public var rsaCertId: String?
        @Named("ecdsaCertId")
        public var ecdsaCertId: String?
        @Named("rsaCertLink")
        public var rsaCertLink: String?
        @Named("ecdsaCertLink")
        public var ecdsaCertLink: String?

        public init(rsaCertId: String? = nil, ecdsaCertId: String? = nil, rsaCertLink: String? = nil, ecdsaCertLink: String? = nil) {
            self.rsaCertId = rsaCertId
            self.ecdsaCertId = ecdsaCertId
            self.rsaCertLink = rsaCertLink
            self.ecdsaCertLink = ecdsaCertLink
        }
    }
}
