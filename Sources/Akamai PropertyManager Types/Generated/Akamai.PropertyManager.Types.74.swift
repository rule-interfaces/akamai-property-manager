import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyHostname: Hashable, Sendable, JSON.Coded {
        @Named("cnameFrom")
        public var cnameFrom: String
        @Named("certStatus")
        public var certStatus: Akamai.PropertyManager.CertificateStatuses?
        @Named("cnameType")
        public var cnameType: String?
        @Named("productionCertType")
        public var productionCertType: Akamai.PropertyManager.PropertyHostname.ProductionCertType?
        @Named("productionCnameTo")
        public var productionCnameTo: String?
        @Named("productionEdgeHostnameId")
        public var productionEdgeHostnameId: String?
        @Named("stagingCertType")
        public var stagingCertType: Akamai.PropertyManager.PropertyHostname.StagingCertType?
        @Named("stagingCnameTo")
        public var stagingCnameTo: String?
        @Named("stagingEdgeHostnameId")
        public var stagingEdgeHostnameId: String?
        @Named("ccmCertStatus")
        public var ccmCertStatus: Akamai.PropertyManager.CertificatePairStatus?
        @Named("ccmCertificates")
        public var ccmCertificates: Akamai.PropertyManager.CertificatePairLinks?
        public var mtls: Akamai.PropertyManager.MutualTLS?
        @Named("tlsConfiguration")
        public var tlsConfiguration: Akamai.PropertyManager.TLSConfiguration?

        @inline(never)
        public init(
            cnameFrom: String,
            certStatus: Akamai.PropertyManager.CertificateStatuses? = nil,
            cnameType: String? = nil,
            productionCertType: Akamai.PropertyManager.PropertyHostname.ProductionCertType? = nil,
            productionCnameTo: String? = nil,
            productionEdgeHostnameId: String? = nil,
            stagingCertType: Akamai.PropertyManager.PropertyHostname.StagingCertType? = nil,
            stagingCnameTo: String? = nil,
            stagingEdgeHostnameId: String? = nil,
            ccmCertStatus: Akamai.PropertyManager.CertificatePairStatus? = nil,
            ccmCertificates: Akamai.PropertyManager.CertificatePairLinks? = nil,
            mtls: Akamai.PropertyManager.MutualTLS? = nil,
            tlsConfiguration: Akamai.PropertyManager.TLSConfiguration? = nil
        ) {
            self.cnameFrom = cnameFrom
            self.certStatus = certStatus
            self.cnameType = cnameType
            self.productionCertType = productionCertType
            self.productionCnameTo = productionCnameTo
            self.productionEdgeHostnameId = productionEdgeHostnameId
            self.stagingCertType = stagingCertType
            self.stagingCnameTo = stagingCnameTo
            self.stagingEdgeHostnameId = stagingEdgeHostnameId
            self.ccmCertStatus = ccmCertStatus
            self.ccmCertificates = ccmCertificates
            self.mtls = mtls
            self.tlsConfiguration = tlsConfiguration
        }
    }
}

extension Akamai.PropertyManager.PropertyHostname.ProductionCertType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CPS_MANAGED": .cpsManaged
            case "DEFAULT": .`default`
            case "CCM": .ccm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cpsManaged: "CPS_MANAGED"
        case .`default`: "DEFAULT"
        case .ccm: "CCM"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.PropertyHostname.StagingCertType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CPS_MANAGED": .cpsManaged
            case "DEFAULT": .`default`
            case "CCM": .ccm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cpsManaged: "CPS_MANAGED"
        case .`default`: "DEFAULT"
        case .ccm: "CCM"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.PropertyHostname {
    public enum ProductionCertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}

extension Akamai.PropertyManager.PropertyHostname {
    public enum StagingCertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}
