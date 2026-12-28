import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CPCodes: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("contractId")
        public var contractId: String?
        public var cpcodes: Akamai.PropertyManager.CPCodes.Cpcodes?
        @Named("groupId")
        public var groupId: String?

        public init(accountId: String? = nil, contractId: String? = nil, cpcodes: Akamai.PropertyManager.CPCodes.Cpcodes? = nil, groupId: String? = nil) {
            self.accountId = accountId
            self.contractId = contractId
            self.cpcodes = cpcodes
            self.groupId = groupId
        }
    }
}

extension Akamai.PropertyManager.CPCodes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cpcodes: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.CPCode]?

        public init(items: [Akamai.PropertyManager.CPCode]? = nil) {
            self.items = items
        }
    }
}
