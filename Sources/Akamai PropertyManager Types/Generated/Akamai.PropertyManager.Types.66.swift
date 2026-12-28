import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleIssue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var title: String?
        public var detail: String?
        public var instance: String?
        @Named("behaviorName")
        public var behaviorName: String?
        @Named("errorLocation")
        public var errorLocation: String?
        @Named("currentRuleFormat")
        public var currentRuleFormat: String?
        @Named("suggestedRuleFormat")
        public var suggestedRuleFormat: String?

        public init(
            type: String,
            title: String? = nil,
            detail: String? = nil,
            instance: String? = nil,
            behaviorName: String? = nil,
            errorLocation: String? = nil,
            currentRuleFormat: String? = nil,
            suggestedRuleFormat: String? = nil
        ) {
            self.type = type
            self.title = title
            self.detail = detail
            self.instance = instance
            self.behaviorName = behaviorName
            self.errorLocation = errorLocation
            self.currentRuleFormat = currentRuleFormat
            self.suggestedRuleFormat = suggestedRuleFormat
        }
    }
}
