public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludeVersion: Hashable, Sendable, JSON.Coded {
        public var etag: String
        @Named("includeVersion")
        public var includeVersion: Int64
        @Named("productId")
        public var productId: String
        @Named("productionStatus")
        public var productionStatus: Akamai.PropertyManager.IncludeVersion.ProductionStatus
        @Named("stagingStatus")
        public var stagingStatus: Akamai.PropertyManager.IncludeVersion.StagingStatus
        @Named("updatedByUser")
        public var updatedByUser: String
        @Named("updatedDate")
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var note: String?
        @Named("ruleFormat")
        public var ruleFormat: String?

        public init(
            etag: String,
            includeVersion: Int64,
            productId: String,
            productionStatus: Akamai.PropertyManager.IncludeVersion.ProductionStatus,
            stagingStatus: Akamai.PropertyManager.IncludeVersion.StagingStatus,
            updatedByUser: String,
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            note: String? = nil,
            ruleFormat: String? = nil
        ) {
            self.etag = etag
            self.includeVersion = includeVersion
            self.productId = productId
            self.productionStatus = productionStatus
            self.stagingStatus = stagingStatus
            self.updatedByUser = updatedByUser
            self.updatedDate = updatedDate
            self.note = note
            self.ruleFormat = ruleFormat
        }
    }
}

extension Akamai.PropertyManager.IncludeVersion.ProductionStatus {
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

extension Akamai.PropertyManager.IncludeVersion.StagingStatus {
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

extension Akamai.PropertyManager.IncludeVersion {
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

extension Akamai.PropertyManager.IncludeVersion {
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
