import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyRules: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("contractId")
        public var contractId: String?
        public var etag: String?
        @Named("groupId")
        public var groupId: String?
        @Named("propertyId")
        public var propertyId: String?
        @Named("propertyVersion")
        public var propertyVersion: Int64?
        @Named("ruleFormat")
        public var ruleFormat: String?
        public var rules: Akamai.PropertyManager.Rule?
        public var comments: String?
        public var errors: [Akamai.PropertyManager.RuleIssue]?
        public var warnings: [Akamai.PropertyManager.RuleIssue]?
        @Named("propertyName")
        public var propertyName: String?

        public init(
            accountId: String? = nil,
            contractId: String? = nil,
            etag: String? = nil,
            groupId: String? = nil,
            propertyId: String? = nil,
            propertyVersion: Int64? = nil,
            ruleFormat: String? = nil,
            rules: Akamai.PropertyManager.Rule? = nil,
            comments: String? = nil,
            errors: [Akamai.PropertyManager.RuleIssue]? = nil,
            warnings: [Akamai.PropertyManager.RuleIssue]? = nil,
            propertyName: String? = nil
        ) {
            self.accountId = accountId
            self.contractId = contractId
            self.etag = etag
            self.groupId = groupId
            self.propertyId = propertyId
            self.propertyVersion = propertyVersion
            self.ruleFormat = ruleFormat
            self.rules = rules
            self.comments = comments
            self.errors = errors
            self.warnings = warnings
            self.propertyName = propertyName
        }
    }
}
