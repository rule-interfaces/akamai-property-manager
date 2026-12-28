import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatePairStatus: Hashable, Sendable, JSON.Coded {
        @Named("rsaProductionStatus")
        public var rsaProductionStatus: String?
        @Named("rsaStagingStatus")
        public var rsaStagingStatus: String?
        @Named("ecdsaProductionStatus")
        public var ecdsaProductionStatus: String?
        @Named("ecdsaStagingStatus")
        public var ecdsaStagingStatus: String?

        public init(rsaProductionStatus: String? = nil, rsaStagingStatus: String? = nil, ecdsaProductionStatus: String? = nil, ecdsaStagingStatus: String? = nil) {
            self.rsaProductionStatus = rsaProductionStatus
            self.rsaStagingStatus = rsaStagingStatus
            self.ecdsaProductionStatus = ecdsaProductionStatus
            self.ecdsaStagingStatus = ecdsaStagingStatus
        }
    }
}
