import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSettings: Hashable, Sendable, JSON.Coded {
        @Named("ruleFormat")
        public var ruleFormat: String
        @Named("usePrefixes")
        public var usePrefixes: Bool

        public init(ruleFormat: String, usePrefixes: Bool) {
            self.ruleFormat = ruleFormat
            self.usePrefixes = usePrefixes
        }
    }
}
