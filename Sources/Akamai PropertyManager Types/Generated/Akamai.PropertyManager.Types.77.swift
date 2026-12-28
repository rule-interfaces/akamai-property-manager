import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionHostname: Hashable, Sendable, JSON.Coded {
        @Named("cnameFrom")
        public var cnameFrom: String
        @Named("cnameType")
        public let cnameType: Akamai.PropertyManager.VersionHostname.CnameType
        @Named("certProvisioningType")
        public var certProvisioningType: Akamai.PropertyManager.VersionHostname.CertProvisioningType?
        @Named("certStatus")
        public var certStatus: Akamai.PropertyManager.CertificateStatuses?
        @Named("cnameTo")
        public var cnameTo: String?
        @Named("edgeHostnameId")
        public var edgeHostnameId: String?
        @Named("ccmCertStatus")
        public var ccmCertStatus: Akamai.PropertyManager.CertificatePairStatus?
        @Named("ccmCertificates")
        public var ccmCertificates: Akamai.PropertyManager.CertificatePairLinks?
        @Named("ccmCertId")
        public var ccmCertId: String?
        @Named("ccmCertLink")
        public var ccmCertLink: String?
        @Named("ccmCertStatuses")
        public var ccmCertStatuses: [Akamai.PropertyManager.VersionHostname.CcmCertStatuses]?
        @Named("domainOwnershipVerification")
        public var domainOwnershipVerification: Akamai.PropertyManager.OwnershipVerification?
        public var mtls: Akamai.PropertyManager.MutualTLS?
        @Named("tlsConfiguration")
        public var tlsConfiguration: Akamai.PropertyManager.TLSConfiguration?

        @inline(never)
        public init(
            cnameFrom: String,
            certProvisioningType: Akamai.PropertyManager.VersionHostname.CertProvisioningType? = nil,
            certStatus: Akamai.PropertyManager.CertificateStatuses? = nil,
            cnameTo: String? = nil,
            edgeHostnameId: String? = nil,
            ccmCertStatus: Akamai.PropertyManager.CertificatePairStatus? = nil,
            ccmCertificates: Akamai.PropertyManager.CertificatePairLinks? = nil,
            ccmCertId: String? = nil,
            ccmCertLink: String? = nil,
            ccmCertStatuses: [Akamai.PropertyManager.VersionHostname.CcmCertStatuses]? = nil,
            domainOwnershipVerification: Akamai.PropertyManager.OwnershipVerification? = nil,
            mtls: Akamai.PropertyManager.MutualTLS? = nil,
            tlsConfiguration: Akamai.PropertyManager.TLSConfiguration? = nil
        ) {
            self.cnameFrom = cnameFrom
            self.certProvisioningType = certProvisioningType
            self.certStatus = certStatus
            self.cnameTo = cnameTo
            self.edgeHostnameId = edgeHostnameId
            self.ccmCertStatus = ccmCertStatus
            self.ccmCertificates = ccmCertificates
            self.ccmCertId = ccmCertId
            self.ccmCertLink = ccmCertLink
            self.ccmCertStatuses = ccmCertStatuses
            self.domainOwnershipVerification = domainOwnershipVerification
            self.mtls = mtls
            self.tlsConfiguration = tlsConfiguration
            self.cnameType = .edgeHostname
        }

        private init(
            cnameFrom: String,
            cnameType: Akamai.PropertyManager.VersionHostname.CnameType,
            certProvisioningType: Akamai.PropertyManager.VersionHostname.CertProvisioningType?,
            certStatus: Akamai.PropertyManager.CertificateStatuses?,
            cnameTo: String?,
            edgeHostnameId: String?,
            ccmCertStatus: Akamai.PropertyManager.CertificatePairStatus?,
            ccmCertificates: Akamai.PropertyManager.CertificatePairLinks?,
            ccmCertId: String?,
            ccmCertLink: String?,
            ccmCertStatuses: [Akamai.PropertyManager.VersionHostname.CcmCertStatuses]?,
            domainOwnershipVerification: Akamai.PropertyManager.OwnershipVerification?,
            mtls: Akamai.PropertyManager.MutualTLS?,
            tlsConfiguration: Akamai.PropertyManager.TLSConfiguration?
        ) {
            self.cnameFrom = cnameFrom
            self.cnameType = cnameType
            self.certProvisioningType = certProvisioningType
            self.certStatus = certStatus
            self.cnameTo = cnameTo
            self.edgeHostnameId = edgeHostnameId
            self.ccmCertStatus = ccmCertStatus
            self.ccmCertificates = ccmCertificates
            self.ccmCertId = ccmCertId
            self.ccmCertLink = ccmCertLink
            self.ccmCertStatuses = ccmCertStatuses
            self.domainOwnershipVerification = domainOwnershipVerification
            self.mtls = mtls
            self.tlsConfiguration = tlsConfiguration
        }
    }
}

extension Akamai.PropertyManager.VersionHostname.CertProvisioningType {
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

extension Akamai.PropertyManager.VersionHostname.CnameType {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.VersionHostname {
    public enum CertProvisioningType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}

extension Akamai.PropertyManager.VersionHostname {
    public enum CnameType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case edgeHostname = "EDGE_HOSTNAME"
    }
}

extension Akamai.PropertyManager.VersionHostname {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcmCertStatuses: Hashable, Sendable, JSON.Coded {
        @Named("keyType")
        public var keyType: String
        public var network: String
        public var status: String

        public init(keyType: String, network: String, status: String) {
            self.keyType = keyType
            self.network = network
            self.status = status
        }
    }
}
