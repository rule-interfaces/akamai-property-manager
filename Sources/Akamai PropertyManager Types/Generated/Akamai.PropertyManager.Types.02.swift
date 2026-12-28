public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkActivation: Hashable, Sendable, JSON.Coded {
        @Named("bulkActivationId")
        public var bulkActivationId: Int64
        @Named("bulkActivationStatus")
        public var bulkActivationStatus: Akamai.PropertyManager.BulkActivation.BulkActivationStatus
        @Named("bulkActivationSubmitDate")
        public var bulkActivationSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("bulkActivationUpdateDate")
        public var bulkActivationUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("activatePropertyVersions")
        public var activatePropertyVersions: [Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions]?
        @Named("defaultActivationSettings")
        public var defaultActivationSettings: Akamai.PropertyManager.BulkActivation.DefaultActivationSettings?
        public var message: String?

        public init(
            bulkActivationId: Int64,
            bulkActivationStatus: Akamai.PropertyManager.BulkActivation.BulkActivationStatus,
            bulkActivationSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            bulkActivationUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            activatePropertyVersions: [Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions]? = nil,
            defaultActivationSettings: Akamai.PropertyManager.BulkActivation.DefaultActivationSettings? = nil,
            message: String? = nil
        ) {
            self.bulkActivationId = bulkActivationId
            self.bulkActivationStatus = bulkActivationStatus
            self.bulkActivationSubmitDate = bulkActivationSubmitDate
            self.bulkActivationUpdateDate = bulkActivationUpdateDate
            self.activatePropertyVersions = activatePropertyVersions
            self.defaultActivationSettings = defaultActivationSettings
            self.message = message
        }
    }
}

extension Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.ActivationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "PENDING": .pending
            case "ZONE_1": .zone1
            case "ZONE_2": .zone2
            case "ZONE_3": .zone3
            case "ABORTED": .aborted
            case "FAILED": .failed
            case "DEACTIVATED": .deactivated
            case "PENDING_DEACTIVATION": .pendingDeactivation
            case "PENDING_CANCELLATION": .pendingCancellation
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .pending: "PENDING"
        case .zone1: "ZONE_1"
        case .zone2: "ZONE_2"
        case .zone3: "ZONE_3"
        case .aborted: "ABORTED"
        case .failed: "FAILED"
        case .deactivated: "DEACTIVATED"
        case .pendingDeactivation: "PENDING_DEACTIVATION"
        case .pendingCancellation: "PENDING_CANCELLATION"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STAGING": .staging
            case "PRODUCTION": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .staging: "STAGING"
        case .production: "PRODUCTION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.TaskStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "IN_PROGRESS": .inProgress
            case "SUBMITTED": .submitted
            case "INTERRUPTED": .interrupted
            case "SUBMISSION_ERROR": .submissionError
            case "COMPLETE": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .inProgress: "IN_PROGRESS"
        case .submitted: "SUBMITTED"
        case .interrupted: "INTERRUPTED"
        case .submissionError: "SUBMISSION_ERROR"
        case .complete: "COMPLETE"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivationErrors: Hashable, Sendable, JSON.Coded {
        public var detail: String?
        public var type: String?

        public init(detail: String? = nil, type: String? = nil) {
            self.detail = detail
            self.type = type
        }
    }
}

extension Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions {
    public enum ActivationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case zone1
        case zone2
        case zone3
        case aborted
        case failed
        case deactivated
        case pendingDeactivation
        case pendingCancellation
        case new
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivationWarnings: Hashable, Sendable, JSON.Coded {
        public var detail: String?
        @Named("messageId")
        public var messageId: String?
        public var type: String?

        public init(detail: String? = nil, messageId: String? = nil, type: String? = nil) {
            self.detail = detail
            self.messageId = messageId
            self.type = type
        }
    }
}

extension Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions {
    public enum TaskStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case submitted
        case interrupted
        case submissionError
        case complete
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkActivation.BulkActivationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETE": .complete
            case "IN_PROGRESS": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .complete: "COMPLETE"
        case .inProgress: "IN_PROGRESS"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkActivation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivatePropertyVersions: Hashable, Sendable, JSON.Coded {
        @Named("acknowledgeAllWarnings")
        public var acknowledgeAllWarnings: Bool
        @Named("activationStatus")
        public var activationStatus: Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.ActivationStatus
        @Named("activationSubmitDate")
        public var activationSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("activationUpdateDate")
        public var activationUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("fastPush")
        public var fastPush: Bool
        public var network: Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.Network
        @Named("propertyActivationLink")
        public var propertyActivationLink: String
        @Named("propertyId")
        public var propertyId: String
        @Named("propertyVersion")
        public var propertyVersion: Int64
        @Named("useFastFallback")
        public var useFastFallback: Bool
        @Named("activationErrors")
        public var activationErrors: [Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.ActivationErrors]?
        @Named("activationWarnings")
        public var activationWarnings: [Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.ActivationWarnings]?
        @Named("fatalError")
        public var fatalError: String?
        public var note: String?
        @Named("notifyEmails")
        public var notifyEmails: [String]?
        @Named("numberOfWarningsFromActivation")
        public var numberOfWarningsFromActivation: Int64?
        @Named("propertyName")
        public var propertyName: String?
        @Named("taskStatus")
        public var taskStatus: Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.TaskStatus?

        public init(
            acknowledgeAllWarnings: Bool,
            activationStatus: Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.ActivationStatus,
            activationSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            activationUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fastPush: Bool,
            network: Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.Network,
            propertyActivationLink: String,
            propertyId: String,
            propertyVersion: Int64,
            useFastFallback: Bool,
            activationErrors: [Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.ActivationErrors]? = nil,
            activationWarnings: [Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.ActivationWarnings]? = nil,
            fatalError: String? = nil,
            note: String? = nil,
            notifyEmails: [String]? = nil,
            numberOfWarningsFromActivation: Int64? = nil,
            propertyName: String? = nil,
            taskStatus: Akamai.PropertyManager.BulkActivation.ActivatePropertyVersions.TaskStatus? = nil
        ) {
            self.acknowledgeAllWarnings = acknowledgeAllWarnings
            self.activationStatus = activationStatus
            self.activationSubmitDate = activationSubmitDate
            self.activationUpdateDate = activationUpdateDate
            self.fastPush = fastPush
            self.network = network
            self.propertyActivationLink = propertyActivationLink
            self.propertyId = propertyId
            self.propertyVersion = propertyVersion
            self.useFastFallback = useFastFallback
            self.activationErrors = activationErrors
            self.activationWarnings = activationWarnings
            self.fatalError = fatalError
            self.note = note
            self.notifyEmails = notifyEmails
            self.numberOfWarningsFromActivation = numberOfWarningsFromActivation
            self.propertyName = propertyName
            self.taskStatus = taskStatus
        }
    }
}

extension Akamai.PropertyManager.BulkActivation {
    public enum BulkActivationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case complete
        case inProgress
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkActivation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultActivationSettings: Hashable, Sendable, JSON.Coded {
        @Named("acknowledgeAllWarnings")
        public var acknowledgeAllWarnings: Bool?
        @Named("fastPush")
        public var fastPush: Bool?
        @Named("notifyEmails")
        public var notifyEmails: [String]?
        @Named("useFastFallback")
        public var useFastFallback: Bool?

        public init(acknowledgeAllWarnings: Bool? = nil, fastPush: Bool? = nil, notifyEmails: [String]? = nil, useFastFallback: Bool? = nil) {
            self.acknowledgeAllWarnings = acknowledgeAllWarnings
            self.fastPush = fastPush
            self.notifyEmails = notifyEmails
            self.useFastFallback = useFastFallback
        }
    }
}
