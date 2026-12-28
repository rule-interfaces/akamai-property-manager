import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostnameActivations: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("contractId")
        public var contractId: String?
        @Named("currentItemCount")
        public var currentItemCount: Int64?
        @Named("groupId")
        public var groupId: String?
        @Named("hostnameActivations")
        public var hostnameActivations: Akamai.PropertyManager.HostnameActivations.HostnameActivationsValue?
        @Named("nextLink")
        public var nextLink: String?
        @Named("prevLink")
        public var prevLink: String?
        @Named("totalItems")
        public var totalItems: Int64?

        public init(
            accountId: String? = nil,
            contractId: String? = nil,
            currentItemCount: Int64? = nil,
            groupId: String? = nil,
            hostnameActivations: Akamai.PropertyManager.HostnameActivations.HostnameActivationsValue? = nil,
            nextLink: String? = nil,
            prevLink: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.accountId = accountId
            self.contractId = contractId
            self.currentItemCount = currentItemCount
            self.groupId = groupId
            self.hostnameActivations = hostnameActivations
            self.nextLink = nextLink
            self.prevLink = prevLink
            self.totalItems = totalItems
        }
    }
}

extension Akamai.PropertyManager.HostnameActivations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostnameActivationsValue: Hashable, Sendable, JSON.Coded {
        @Named("currentItemCount")
        public var currentItemCount: Int64?
        public var items: [Akamai.PropertyManager.HostnameActivation]?
        @Named("nextLink")
        public var nextLink: String?
        @Named("previousLink")
        public var previousLink: String?
        @Named("totalItems")
        public var totalItems: Int64?

        public init(currentItemCount: Int64? = nil, items: [Akamai.PropertyManager.HostnameActivation]? = nil, nextLink: String? = nil, previousLink: String? = nil, totalItems: Int64? = nil) {
            self.currentItemCount = currentItemCount
            self.items = items
            self.nextLink = nextLink
            self.previousLink = previousLink
            self.totalItems = totalItems
        }
    }
}
