public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleVariable: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool
        public var name: String
        public var sensitive: Bool
        public var description: String?
        public var value: String?

        public init(hidden: Bool, name: String, sensitive: Bool, description: String? = nil, value: String? = nil) {
            self.hidden = hidden
            self.name = name
            self.sensitive = sensitive
            self.description = description
            self.value = value
        }
    }
}
