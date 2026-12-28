import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatePair: Hashable, Sendable, JSON.Coded {
        @Named("rsaCertId")
        public var rsaCertId: String?
        @Named("ecdsaCertId")
        public var ecdsaCertId: String?

        public init(rsaCertId: String? = nil, ecdsaCertId: String? = nil) {
            self.rsaCertId = rsaCertId
            self.ecdsaCertId = ecdsaCertId
        }
    }
}
