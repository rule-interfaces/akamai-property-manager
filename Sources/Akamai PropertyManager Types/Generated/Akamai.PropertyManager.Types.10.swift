import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomBehaviors: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("customBehaviors")
        public var customBehaviors: Akamai.PropertyManager.CustomBehaviors.CustomBehaviorsValue?

        public init(accountId: String? = nil, customBehaviors: Akamai.PropertyManager.CustomBehaviors.CustomBehaviorsValue? = nil) {
            self.accountId = accountId
            self.customBehaviors = customBehaviors
        }
    }
}

extension Akamai.PropertyManager.CustomBehaviors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomBehaviorsValue: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.CustomBehavior]?

        public init(items: [Akamai.PropertyManager.CustomBehavior]? = nil) {
            self.items = items
        }
    }
}
