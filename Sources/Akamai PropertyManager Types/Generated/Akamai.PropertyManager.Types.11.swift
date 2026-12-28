import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomOverrides: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("customOverrides")
        public var customOverrides: Akamai.PropertyManager.CustomOverrides.CustomOverridesValue?

        public init(accountId: String? = nil, customOverrides: Akamai.PropertyManager.CustomOverrides.CustomOverridesValue? = nil) {
            self.accountId = accountId
            self.customOverrides = customOverrides
        }
    }
}

extension Akamai.PropertyManager.CustomOverrides {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomOverridesValue: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.CustomOverride]?

        public init(items: [Akamai.PropertyManager.CustomOverride]? = nil) {
            self.items = items
        }
    }
}
