import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EdgeHostnames: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("contractId")
        public var contractId: String?
        @Named("edgeHostnames")
        public var edgeHostnames: Akamai.PropertyManager.EdgeHostnames.EdgeHostnamesValue?
        @Named("groupId")
        public var groupId: String?

        public init(accountId: String? = nil, contractId: String? = nil, edgeHostnames: Akamai.PropertyManager.EdgeHostnames.EdgeHostnamesValue? = nil, groupId: String? = nil) {
            self.accountId = accountId
            self.contractId = contractId
            self.edgeHostnames = edgeHostnames
            self.groupId = groupId
        }
    }
}

extension Akamai.PropertyManager.EdgeHostnames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EdgeHostnamesValue: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.EdgeHostname]?

        public init(items: [Akamai.PropertyManager.EdgeHostname]? = nil) {
            self.items = items
        }
    }
}
