import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyActivations: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var activations: Akamai.PropertyManager.PropertyActivations.Activations?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?

        public init(accountId: String? = nil, activations: Akamai.PropertyManager.PropertyActivations.Activations? = nil, contractId: String? = nil, groupId: String? = nil) {
            self.accountId = accountId
            self.activations = activations
            self.contractId = contractId
            self.groupId = groupId
        }
    }
}

extension Akamai.PropertyManager.PropertyActivations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activations: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.PropertyActivation]?

        public init(items: [Akamai.PropertyManager.PropertyActivation]? = nil) {
            self.items = items
        }
    }
}
