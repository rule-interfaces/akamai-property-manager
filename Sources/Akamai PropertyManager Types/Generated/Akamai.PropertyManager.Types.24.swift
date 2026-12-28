import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableCriteria: Hashable, Sendable, JSON.Coded {
        @Named("contractId")
        public var contractId: String?
        public var criteria: Akamai.PropertyManager.AvailableCriteria.Criteria?
        @Named("groupId")
        public var groupId: String?
        @Named("productId")
        public var productId: String?
        @Named("ruleFormat")
        public var ruleFormat: String?

        public init(contractId: String? = nil, criteria: Akamai.PropertyManager.AvailableCriteria.Criteria? = nil, groupId: String? = nil, productId: String? = nil, ruleFormat: String? = nil) {
            self.contractId = contractId
            self.criteria = criteria
            self.groupId = groupId
            self.productId = productId
            self.ruleFormat = ruleFormat
        }
    }
}

extension Akamai.PropertyManager.AvailableCriteria {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.AvailableCriterion]?

        public init(items: [Akamai.PropertyManager.AvailableCriterion]? = nil) {
            self.items = items
        }
    }
}
