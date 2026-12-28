import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostnameAssignment: Hashable, Sendable, JSON.Coded {
        @Named("cnameFrom")
        public var cnameFrom: String
        @Named("certProvisioningType")
        public var certProvisioningType: Akamai.PropertyManager.HostnameAssignment.CertProvisioningType?
        @Named("cnameTo")
        public var cnameTo: String?
        @Named("cnameType")
        public var cnameType: String?
        @Named("edgeHostnameId")
        public var edgeHostnameId: String?
        @Named("ccmCertId")
        public var ccmCertId: String?
        @Named("ccmCertificates")
        public var ccmCertificates: Akamai.PropertyManager.CertificatePair?
        public var mtls: Akamai.PropertyManager.MutualTLS?
        @Named("tlsConfiguration")
        public var tlsConfiguration: Akamai.PropertyManager.TLSConfiguration?

        public init(
            cnameFrom: String,
            certProvisioningType: Akamai.PropertyManager.HostnameAssignment.CertProvisioningType? = nil,
            cnameTo: String? = nil,
            cnameType: String? = nil,
            edgeHostnameId: String? = nil,
            ccmCertId: String? = nil,
            ccmCertificates: Akamai.PropertyManager.CertificatePair? = nil,
            mtls: Akamai.PropertyManager.MutualTLS? = nil,
            tlsConfiguration: Akamai.PropertyManager.TLSConfiguration? = nil
        ) {
            self.cnameFrom = cnameFrom
            self.certProvisioningType = certProvisioningType
            self.cnameTo = cnameTo
            self.cnameType = cnameType
            self.edgeHostnameId = edgeHostnameId
            self.ccmCertId = ccmCertId
            self.ccmCertificates = ccmCertificates
            self.mtls = mtls
            self.tlsConfiguration = tlsConfiguration
        }
    }
}

extension Akamai.PropertyManager.HostnameAssignment.CertProvisioningType {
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

extension Akamai.PropertyManager.HostnameAssignment {
    public enum CertProvisioningType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}
