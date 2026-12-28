import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludeRules: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("contractId")
        public var contractId: String?
        public var etag: String?
        @Named("groupId")
        public var groupId: String?
        @Named("includeId")
        public var includeId: String?
        @Named("includeName")
        public var includeName: String?
        @Named("includeType")
        public var includeType: Akamai.PropertyManager.IncludeRules.IncludeType?
        @Named("includeVersion")
        public var includeVersion: Int64?
        @Named("ruleFormat")
        public var ruleFormat: String?
        public var rules: Akamai.PropertyManager.Rule?
        public var comments: String?
        public var errors: [Akamai.PropertyManager.RuleIssue]?
        public var warnings: [Akamai.PropertyManager.RuleIssue]?

        public init(
            accountId: String? = nil,
            contractId: String? = nil,
            etag: String? = nil,
            groupId: String? = nil,
            includeId: String? = nil,
            includeName: String? = nil,
            includeType: Akamai.PropertyManager.IncludeRules.IncludeType? = nil,
            includeVersion: Int64? = nil,
            ruleFormat: String? = nil,
            rules: Akamai.PropertyManager.Rule? = nil,
            comments: String? = nil,
            errors: [Akamai.PropertyManager.RuleIssue]? = nil,
            warnings: [Akamai.PropertyManager.RuleIssue]? = nil
        ) {
            self.accountId = accountId
            self.contractId = contractId
            self.etag = etag
            self.groupId = groupId
            self.includeId = includeId
            self.includeName = includeName
            self.includeType = includeType
            self.includeVersion = includeVersion
            self.ruleFormat = ruleFormat
            self.rules = rules
            self.comments = comments
            self.errors = errors
            self.warnings = warnings
        }
    }
}

extension Akamai.PropertyManager.IncludeRules.IncludeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMON_SETTINGS": .commonSettings
            case "MICROSERVICES": .microservices
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commonSettings: "COMMON_SETTINGS"
        case .microservices: "MICROSERVICES"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.IncludeRules {
    public enum IncludeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commonSettings
        case microservices
        case other(String)
    }
}
