import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludeActivations: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var activations: Akamai.PropertyManager.IncludeActivations.Activations?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        public var validations: Akamai.PropertyManager.ActivationValidation?

        public init(
            accountId: String? = nil,
            activations: Akamai.PropertyManager.IncludeActivations.Activations? = nil,
            contractId: String? = nil,
            groupId: String? = nil,
            validations: Akamai.PropertyManager.ActivationValidation? = nil
        ) {
            self.accountId = accountId
            self.activations = activations
            self.contractId = contractId
            self.groupId = groupId
            self.validations = validations
        }
    }
}

extension Akamai.PropertyManager.IncludeActivations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activations: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.IncludeActivation]?

        public init(items: [Akamai.PropertyManager.IncludeActivation]? = nil) {
            self.items = items
        }
    }
}
