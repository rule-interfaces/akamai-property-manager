public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyVersion: Hashable, Sendable, JSON.Coded {
        public var etag: String
        @Named("productId")
        public var productId: String
        @Named("productionStatus")
        public var productionStatus: Akamai.PropertyManager.PropertyVersion.ProductionStatus
        @Named("propertyVersion")
        public var propertyVersion: Int64
        @Named("stagingStatus")
        public var stagingStatus: Akamai.PropertyManager.PropertyVersion.StagingStatus
        @Named("updatedByUser")
        public var updatedByUser: String
        @Named("updatedDate")
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var note: String?
        @Named("ruleFormat")
        public var ruleFormat: String?

        public init(
            etag: String,
            productId: String,
            productionStatus: Akamai.PropertyManager.PropertyVersion.ProductionStatus,
            propertyVersion: Int64,
            stagingStatus: Akamai.PropertyManager.PropertyVersion.StagingStatus,
            updatedByUser: String,
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            note: String? = nil,
            ruleFormat: String? = nil
        ) {
            self.etag = etag
            self.productId = productId
            self.productionStatus = productionStatus
            self.propertyVersion = propertyVersion
            self.stagingStatus = stagingStatus
            self.updatedByUser = updatedByUser
            self.updatedDate = updatedDate
            self.note = note
            self.ruleFormat = ruleFormat
        }
    }
}

extension Akamai.PropertyManager.PropertyVersion.ProductionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "PENDING": .pending
            case "ABORTED": .aborted
            case "DEACTIVATED": .deactivated
            case "PENDING_DEACTIVATION": .pendingDeactivation
            case "PENDING_CANCELLATION": .pendingCancellation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .pending: "PENDING"
        case .aborted: "ABORTED"
        case .deactivated: "DEACTIVATED"
        case .pendingDeactivation: "PENDING_DEACTIVATION"
        case .pendingCancellation: "PENDING_CANCELLATION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.PropertyVersion.StagingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "PENDING": .pending
            case "ABORTED": .aborted
            case "DEACTIVATED": .deactivated
            case "PENDING_DEACTIVATION": .pendingDeactivation
            case "PENDING_CANCELLATION": .pendingCancellation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .pending: "PENDING"
        case .aborted: "ABORTED"
        case .deactivated: "DEACTIVATED"
        case .pendingDeactivation: "PENDING_DEACTIVATION"
        case .pendingCancellation: "PENDING_CANCELLATION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.PropertyVersion {
    public enum ProductionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case aborted
        case deactivated
        case pendingDeactivation
        case pendingCancellation
        case other(String)
    }
}

extension Akamai.PropertyManager.PropertyVersion {
    public enum StagingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case aborted
        case deactivated
        case pendingDeactivation
        case pendingCancellation
        case other(String)
    }
}
