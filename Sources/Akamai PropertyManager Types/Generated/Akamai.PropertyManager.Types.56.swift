public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludeActivation: Hashable, Sendable, JSON.Coded {
        @Named("activationType")
        public var activationType: Akamai.PropertyManager.IncludeActivation.ActivationType
        @Named("includeId")
        public var includeId: String
        @Named("includeName")
        public var includeName: String
        public var network: Akamai.PropertyManager.IncludeActivation.Network
        @Named("notifyEmails")
        public var notifyEmails: [String]
        public var status: Akamai.PropertyManager.IncludeActivation.Status
        @Named("submitDate")
        public var submitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updateDate")
        public var updateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("accountId")
        public var accountId: String?
        @Named("fmaActivationState")
        public var fmaActivationState: Akamai.PropertyManager.IncludeActivation.FmaActivationState?
        @Named("groupId")
        public var groupId: String?
        @Named("includeActivationId")
        public var includeActivationId: String?
        @Named("includeVersion")
        public var includeVersion: Int64?
        public var note: String?
        @Named("failureCause")
        public var failureCause: JSON?
        @Named("includeType")
        public var includeType: Akamai.PropertyManager.IncludeActivation.IncludeType?
        @Named("activationId")
        public var activationId: String?
        @Named("fallbackInfo")
        public var fallbackInfo: Akamai.PropertyManager.FallbackInfo?

        public init(
            activationType: Akamai.PropertyManager.IncludeActivation.ActivationType,
            includeId: String,
            includeName: String,
            network: Akamai.PropertyManager.IncludeActivation.Network,
            notifyEmails: [String],
            status: Akamai.PropertyManager.IncludeActivation.Status,
            submitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            accountId: String? = nil,
            fmaActivationState: Akamai.PropertyManager.IncludeActivation.FmaActivationState? = nil,
            groupId: String? = nil,
            includeActivationId: String? = nil,
            includeVersion: Int64? = nil,
            note: String? = nil,
            failureCause: JSON? = nil,
            includeType: Akamai.PropertyManager.IncludeActivation.IncludeType? = nil,
            activationId: String? = nil,
            fallbackInfo: Akamai.PropertyManager.FallbackInfo? = nil
        ) {
            self.activationType = activationType
            self.includeId = includeId
            self.includeName = includeName
            self.network = network
            self.notifyEmails = notifyEmails
            self.status = status
            self.submitDate = submitDate
            self.updateDate = updateDate
            self.accountId = accountId
            self.fmaActivationState = fmaActivationState
            self.groupId = groupId
            self.includeActivationId = includeActivationId
            self.includeVersion = includeVersion
            self.note = note
            self.failureCause = failureCause
            self.includeType = includeType
            self.activationId = activationId
            self.fallbackInfo = fallbackInfo
        }
    }
}

extension Akamai.PropertyManager.IncludeActivation.ActivationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVATE": .activate
            case "DEACTIVATE": .deactivate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activate: "ACTIVATE"
        case .deactivate: "DEACTIVATE"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.IncludeActivation.FmaActivationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "steady": .steady
            case "received": .received
            case "lived": .lived
            case "deployed": .deployed
            case "cancelling": .cancelling
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .steady: "steady"
        case .received: "received"
        case .lived: "lived"
        case .deployed: "deployed"
        case .cancelling: "cancelling"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.IncludeActivation.Network {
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

extension Akamai.PropertyManager.IncludeActivation.Status {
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

extension Akamai.PropertyManager.IncludeActivation.IncludeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MICROSERVICES": .microservices
            case "COMMON_SETTINGS": .commonSettings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .microservices: "MICROSERVICES"
        case .commonSettings: "COMMON_SETTINGS"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.IncludeActivation {
    public enum ActivationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activate
        case deactivate
        case other(String)
    }
}

extension Akamai.PropertyManager.IncludeActivation {
    public enum FmaActivationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case steady
        case received
        case lived
        case deployed
        case cancelling
        case other(String)
    }
}

extension Akamai.PropertyManager.IncludeActivation {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}

extension Akamai.PropertyManager.IncludeActivation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Akamai.PropertyManager.IncludeActivation {
    public enum IncludeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case microservices
        case commonSettings
        case other(String)
    }
}
