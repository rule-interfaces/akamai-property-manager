import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TLSConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("cipherProfile")
        public var cipherProfile: String?
        @Named("disallowedTlsVersions")
        public var disallowedTlsVersions: [String]?
        @Named("fipsMode")
        public var fipsMode: Bool?
        @Named("stapleServerOcspResponse")
        public var stapleServerOcspResponse: Bool?

        public init(cipherProfile: String? = nil, disallowedTlsVersions: [String]? = nil, fipsMode: Bool? = nil, stapleServerOcspResponse: Bool? = nil) {
            self.cipherProfile = cipherProfile
            self.disallowedTlsVersions = disallowedTlsVersions
            self.fipsMode = fipsMode
            self.stapleServerOcspResponse = stapleServerOcspResponse
        }
    }
}
