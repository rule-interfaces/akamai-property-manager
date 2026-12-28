import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BucketHostname: Hashable, Sendable, JSON.Coded {
        @Named("cnameFrom")
        public var cnameFrom: String
        @Named("certProvisioningType")
        public var certProvisioningType: Akamai.PropertyManager.BucketHostname.CertProvisioningType?
        @Named("certStatus")
        public var certStatus: Akamai.PropertyManager.CertificateStatuses?
        @Named("cnameTo")
        public var cnameTo: String?
        @Named("cnameType")
        public var cnameType: String?
        @Named("edgeHostnameId")
        public var edgeHostnameId: String?
        public var action: String?

        public init(
            cnameFrom: String,
            certProvisioningType: Akamai.PropertyManager.BucketHostname.CertProvisioningType? = nil,
            certStatus: Akamai.PropertyManager.CertificateStatuses? = nil,
            cnameTo: String? = nil,
            cnameType: String? = nil,
            edgeHostnameId: String? = nil,
            action: String? = nil
        ) {
            self.cnameFrom = cnameFrom
            self.certProvisioningType = certProvisioningType
            self.certStatus = certStatus
            self.cnameTo = cnameTo
            self.cnameType = cnameType
            self.edgeHostnameId = edgeHostnameId
            self.action = action
        }
    }
}

extension Akamai.PropertyManager.BucketHostname.CertProvisioningType {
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

extension Akamai.PropertyManager.BucketHostname {
    public enum CertProvisioningType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}
