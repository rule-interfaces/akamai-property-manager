public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostnameActivation: Hashable, Sendable, JSON.Coded {
        @Named("activationType")
        public var activationType: Akamai.PropertyManager.HostnameActivation.ActivationType
        @Named("hostnameActivationId")
        public var hostnameActivationId: String
        public var network: Akamai.PropertyManager.HostnameActivation.Network
        @Named("notifyEmails")
        public var notifyEmails: [String]
        @Named("propertyId")
        public var propertyId: String
        @Named("propertyName")
        public var propertyName: String
        public var status: Akamai.PropertyManager.HostnameActivation.Status
        @Named("submitDate")
        public var submitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updateDate")
        public var updateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("accountId")
        public var accountId: String?
        @Named("groupId")
        public var groupId: String?
        public var note: String?
        @Named("propertyVersion")
        public var propertyVersion: Int64?
        @Named("activationId")
        public var activationId: String?
        @Named("fallbackInfo")
        public var fallbackInfo: Akamai.PropertyManager.FallbackInfo?
        @Named("fmaActivationState")
        public var fmaActivationState: Akamai.PropertyManager.HostnameActivation.FmaActivationState?
        public var hostnames: Akamai.PropertyManager.HostnameActivation.Hostnames?

        public init(
            activationType: Akamai.PropertyManager.HostnameActivation.ActivationType,
            hostnameActivationId: String,
            network: Akamai.PropertyManager.HostnameActivation.Network,
            notifyEmails: [String],
            propertyId: String,
            propertyName: String,
            status: Akamai.PropertyManager.HostnameActivation.Status,
            submitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            accountId: String? = nil,
            groupId: String? = nil,
            note: String? = nil,
            propertyVersion: Int64? = nil,
            activationId: String? = nil,
            fallbackInfo: Akamai.PropertyManager.FallbackInfo? = nil,
            fmaActivationState: Akamai.PropertyManager.HostnameActivation.FmaActivationState? = nil,
            hostnames: Akamai.PropertyManager.HostnameActivation.Hostnames? = nil
        ) {
            self.activationType = activationType
            self.hostnameActivationId = hostnameActivationId
            self.network = network
            self.notifyEmails = notifyEmails
            self.propertyId = propertyId
            self.propertyName = propertyName
            self.status = status
            self.submitDate = submitDate
            self.updateDate = updateDate
            self.accountId = accountId
            self.groupId = groupId
            self.note = note
            self.propertyVersion = propertyVersion
            self.activationId = activationId
            self.fallbackInfo = fallbackInfo
            self.fmaActivationState = fmaActivationState
            self.hostnames = hostnames
        }
    }
}

extension Akamai.PropertyManager.HostnameActivation.ActivationType {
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

extension Akamai.PropertyManager.HostnameActivation.Network {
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

extension Akamai.PropertyManager.HostnameActivation.Status {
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

extension Akamai.PropertyManager.HostnameActivation.FmaActivationState {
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

extension Akamai.PropertyManager.HostnameActivation {
    public enum ActivationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activate
        case deactivate
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameActivation {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameActivation {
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

extension Akamai.PropertyManager.HostnameActivation {
    public enum FmaActivationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case steady
        case received
        case lived
        case deployed
        case cancelling
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameActivation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hostnames: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.BucketHostname]?

        public init(items: [Akamai.PropertyManager.BucketHostname]? = nil) {
            self.items = items
        }
    }
}
