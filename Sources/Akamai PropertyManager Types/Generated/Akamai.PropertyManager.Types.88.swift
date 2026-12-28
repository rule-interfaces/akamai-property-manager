public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateStatus: Hashable, Sendable, JSON.Coded {
        public var status: Akamai.PropertyManager.CertificateStatus.Status

        public init(status: Akamai.PropertyManager.CertificateStatus.Status) {
            self.status = status
        }
    }
}

extension Akamai.PropertyManager.CertificateStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEPLOYING": .deploying
            case "PENDING": .pending
            case "NEEDS_ACTIVATION": .needsActivation
            case "DEPLOYED": .deployed
            case "STALLED": .stalled
            case "PROHIBITED_DOMAIN_FAILURE": .prohibitedDomainFailure
            case "CAA_MISMATCH_RETRYING": .caaMismatchRetrying
            case "CAA_MISMATCH_FAILURE": .caaMismatchFailure
            case "EXPIRING_SOON_NEEDS_VALIDATION": .expiringSoonNeedsValidation
            case "EXPIRED_NEEDS_VALIDATION": .expiredNeedsValidation
            case "CNAME_MISSING_FAILURE": .cnameMissingFailure
            case "UNKNOWN_FAILURE": .unknownFailure
            case "NEEDS_VALIDATION": .needsValidation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deploying: "DEPLOYING"
        case .pending: "PENDING"
        case .needsActivation: "NEEDS_ACTIVATION"
        case .deployed: "DEPLOYED"
        case .stalled: "STALLED"
        case .prohibitedDomainFailure: "PROHIBITED_DOMAIN_FAILURE"
        case .caaMismatchRetrying: "CAA_MISMATCH_RETRYING"
        case .caaMismatchFailure: "CAA_MISMATCH_FAILURE"
        case .expiringSoonNeedsValidation: "EXPIRING_SOON_NEEDS_VALIDATION"
        case .expiredNeedsValidation: "EXPIRED_NEEDS_VALIDATION"
        case .cnameMissingFailure: "CNAME_MISSING_FAILURE"
        case .unknownFailure: "UNKNOWN_FAILURE"
        case .needsValidation: "NEEDS_VALIDATION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.CertificateStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploying
        case pending
        case needsActivation
        case deployed
        case stalled
        case prohibitedDomainFailure
        case caaMismatchRetrying
        case caaMismatchFailure
        case expiringSoonNeedsValidation
        case expiredNeedsValidation
        case cnameMissingFailure
        case unknownFailure
        case needsValidation
        case other(String)
    }
}
