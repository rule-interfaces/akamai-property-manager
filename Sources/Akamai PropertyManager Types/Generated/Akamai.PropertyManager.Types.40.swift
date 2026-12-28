import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleFormats: Hashable, Sendable, JSON.Coded {
        @Named("ruleFormats")
        public var ruleFormats: Akamai.PropertyManager.RuleFormats.RuleFormatsValue?

        public init(ruleFormats: Akamai.PropertyManager.RuleFormats.RuleFormatsValue? = nil) {
            self.ruleFormats = ruleFormats
        }
    }
}

extension Akamai.PropertyManager.RuleFormats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleFormatsValue: Hashable, Sendable, JSON.Coded {
        public var items: [String]?

        public init(items: [String]? = nil) {
            self.items = items
        }
    }
}
