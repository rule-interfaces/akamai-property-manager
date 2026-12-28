import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("accountName")
        public var accountName: String?
        public var groups: Akamai.PropertyManager.Groups.GroupsValue?

        public init(accountId: String? = nil, accountName: String? = nil, groups: Akamai.PropertyManager.Groups.GroupsValue? = nil) {
            self.accountId = accountId
            self.accountName = accountName
            self.groups = groups
        }
    }
}

extension Akamai.PropertyManager.Groups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupsValue: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.Group]?

        public init(items: [Akamai.PropertyManager.Group]? = nil) {
            self.items = items
        }
    }
}
