import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contracts: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var contracts: Akamai.PropertyManager.Contracts.ContractsValue?

        public init(accountId: String? = nil, contracts: Akamai.PropertyManager.Contracts.ContractsValue? = nil) {
            self.accountId = accountId
            self.contracts = contracts
        }
    }
}

extension Akamai.PropertyManager.Contracts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContractsValue: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.Contract]?

        public init(items: [Akamai.PropertyManager.Contract]? = nil) {
            self.items = items
        }
    }
}
