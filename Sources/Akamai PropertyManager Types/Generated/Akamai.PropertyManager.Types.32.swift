import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostnameDifferences: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        @Named("propertyId")
        public var propertyId: String
        public var hostnames: Akamai.PropertyManager.HostnameDifferences.Hostnames?

        public init(accountId: String, contractId: String, groupId: String, propertyId: String, hostnames: Akamai.PropertyManager.HostnameDifferences.Hostnames? = nil) {
            self.accountId = accountId
            self.contractId = contractId
            self.groupId = groupId
            self.propertyId = propertyId
            self.hostnames = hostnames
        }
    }
}

extension Akamai.PropertyManager.HostnameDifferences {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hostnames: Hashable, Sendable, JSON.Coded {
        @Named("currentItemCount")
        public var currentItemCount: Int64?
        public var items: [Akamai.PropertyManager.HostnameDifference]?
        @Named("nextLink")
        public var nextLink: String?
        @Named("previousLink")
        public var previousLink: String?
        @Named("totalItems")
        public var totalItems: Int64?

        public init(currentItemCount: Int64? = nil, items: [Akamai.PropertyManager.HostnameDifference]? = nil, nextLink: String? = nil, previousLink: String? = nil, totalItems: Int64? = nil) {
            self.currentItemCount = currentItemCount
            self.items = items
            self.nextLink = nextLink
            self.previousLink = previousLink
            self.totalItems = totalItems
        }
    }
}
