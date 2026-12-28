import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludeValidation: Hashable, Sendable, JSON.Coded {
        public var result: String
        public var messages: [Akamai.PropertyManager.IncludeValidation.Messages]?
        public var stats: Akamai.PropertyManager.IncludeValidation.Stats?
        @Named("validationTag")
        public var validationTag: String?

        public init(result: String, messages: [Akamai.PropertyManager.IncludeValidation.Messages]? = nil, stats: Akamai.PropertyManager.IncludeValidation.Stats? = nil, validationTag: String? = nil) {
            self.result = result
            self.messages = messages
            self.stats = stats
            self.validationTag = validationTag
        }
    }
}

extension Akamai.PropertyManager.IncludeValidation.Messages.MessageParams.NodeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "feature": .feature
            case "condition": .condition
            case "rule": .rule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .feature: "feature"
        case .condition: "condition"
        case .rule: "rule"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.IncludeValidation.Messages.MessageParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Node: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uuid: String

        public init(name: String, uuid: String) {
            self.name = name
            self.uuid = uuid
        }
    }
}

extension Akamai.PropertyManager.IncludeValidation.Messages.MessageParams {
    public enum NodeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case feature
        case condition
        case rule
        case other(String)
    }
}

extension Akamai.PropertyManager.IncludeValidation.Messages.MessageParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParentRule: Hashable, Sendable, JSON.Coded {
        public var uuid: String

        public init(uuid: String) {
            self.uuid = uuid
        }
    }
}

extension Akamai.PropertyManager.IncludeValidation.Messages.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FATAL": .fatal
            case "ERROR": .error
            case "WARNING": .warning
            case "INFO": .info
            case "OK": .ok
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fatal: "FATAL"
        case .error: "ERROR"
        case .warning: "WARNING"
        case .info: "INFO"
        case .ok: "OK"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.IncludeValidation.Messages.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MUI": .mui
            case "VALIDATION_ENGINE": .validationEngine
            case "TOOLKIT": .toolkit
            case "LOCK_CONSTRAINTS": .lockConstraints
            case "HOSTNAME_CHECK": .hostnameCheck
            case "ORIGIN_ACL": .originAcl
            case "API": .api
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mui: "MUI"
        case .validationEngine: "VALIDATION_ENGINE"
        case .toolkit: "TOOLKIT"
        case .lockConstraints: "LOCK_CONSTRAINTS"
        case .hostnameCheck: "HOSTNAME_CHECK"
        case .originAcl: "ORIGIN_ACL"
        case .api: "API"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.IncludeValidation.Messages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageParams: Hashable, Sendable, JSON.Coded {
        @Named("messageType")
        public var messageType: String
        public var node: Akamai.PropertyManager.IncludeValidation.Messages.MessageParams.Node
        @Named("nodeLocation")
        public var nodeLocation: String
        @Named("nodeType")
        public var nodeType: Akamai.PropertyManager.IncludeValidation.Messages.MessageParams.NodeType
        @Named("parentRule")
        public var parentRule: Akamai.PropertyManager.IncludeValidation.Messages.MessageParams.ParentRule
        public var severity: String

        public init(
            messageType: String,
            node: Akamai.PropertyManager.IncludeValidation.Messages.MessageParams.Node,
            nodeLocation: String,
            nodeType: Akamai.PropertyManager.IncludeValidation.Messages.MessageParams.NodeType,
            parentRule: Akamai.PropertyManager.IncludeValidation.Messages.MessageParams.ParentRule,
            severity: String
        ) {
            self.messageType = messageType
            self.node = node
            self.nodeLocation = nodeLocation
            self.nodeType = nodeType
            self.parentRule = parentRule
            self.severity = severity
        }
    }
}

extension Akamai.PropertyManager.IncludeValidation.Messages {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fatal
        case error
        case warning
        case info
        case ok
        case unknown
        case other(String)
    }
}

extension Akamai.PropertyManager.IncludeValidation.Messages {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mui
        case validationEngine
        case toolkit
        case lockConstraints
        case hostnameCheck
        case originAcl
        case api
        case other(String)
    }
}

extension Akamai.PropertyManager.IncludeValidation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        @Named("autoIgnored")
        public var autoIgnored: Bool
        public var id: String
        @Named("messageId")
        public var messageId: String
        @Named("messageParams")
        public var messageParams: [Akamai.PropertyManager.IncludeValidation.Messages.MessageParams]
        public var severity: Akamai.PropertyManager.IncludeValidation.Messages.Severity
        public var source: Akamai.PropertyManager.IncludeValidation.Messages.Source
        @Named("userHidden")
        public var userHidden: Bool
        @Named("userSignedOff")
        public var userSignedOff: Bool

        public init(
            autoIgnored: Bool,
            id: String,
            messageId: String,
            messageParams: [Akamai.PropertyManager.IncludeValidation.Messages.MessageParams],
            severity: Akamai.PropertyManager.IncludeValidation.Messages.Severity,
            source: Akamai.PropertyManager.IncludeValidation.Messages.Source,
            userHidden: Bool,
            userSignedOff: Bool
        ) {
            self.autoIgnored = autoIgnored
            self.id = id
            self.messageId = messageId
            self.messageParams = messageParams
            self.severity = severity
            self.source = source
            self.userHidden = userHidden
            self.userSignedOff = userSignedOff
        }
    }
}

extension Akamai.PropertyManager.IncludeValidation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        @Named("elementsPerInclude")
        public var elementsPerInclude: Int64
        @Named("numBehaviors")
        public var numBehaviors: Int64
        @Named("numConditions")
        public var numConditions: Int64
        @Named("numTopLevelChildren")
        public var numTopLevelChildren: Int64

        public init(elementsPerInclude: Int64, numBehaviors: Int64, numConditions: Int64, numTopLevelChildren: Int64) {
            self.elementsPerInclude = elementsPerInclude
            self.numBehaviors = numBehaviors
            self.numConditions = numConditions
            self.numTopLevelChildren = numTopLevelChildren
        }
    }
}
