import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableBehaviors: Hashable, Sendable, JSON.Coded {
        public var behaviors: Akamai.PropertyManager.AvailableBehaviors.Behaviors?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("productId")
        public var productId: String?
        @Named("ruleFormat")
        public var ruleFormat: String?

        public init(behaviors: Akamai.PropertyManager.AvailableBehaviors.Behaviors? = nil, contractId: String? = nil, groupId: String? = nil, productId: String? = nil, ruleFormat: String? = nil) {
            self.behaviors = behaviors
            self.contractId = contractId
            self.groupId = groupId
            self.productId = productId
            self.ruleFormat = ruleFormat
        }
    }
}

extension Akamai.PropertyManager.AvailableBehaviors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Behaviors: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.AvailableBehavior]?

        public init(items: [Akamai.PropertyManager.AvailableBehavior]? = nil) {
            self.items = items
        }
    }
}
