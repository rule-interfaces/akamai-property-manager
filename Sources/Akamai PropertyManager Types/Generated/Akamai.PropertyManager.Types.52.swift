import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        @Named("contractIds")
        public var contractIds: [String]
        @Named("groupId")
        public var groupId: String
        @Named("groupName")
        public var groupName: String
        @Named("parentGroupId")
        public var parentGroupId: String?

        public init(contractIds: [String], groupId: String, groupName: String, parentGroupId: String? = nil) {
            self.contractIds = contractIds
            self.groupId = groupId
            self.groupName = groupName
            self.parentGroupId = parentGroupId
        }
    }
}
