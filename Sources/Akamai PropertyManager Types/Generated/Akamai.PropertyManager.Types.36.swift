import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionHostnames: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("contractId")
        public var contractId: String?
        public var etag: String?
        @Named("groupId")
        public var groupId: String?
        public var hostnames: Akamai.PropertyManager.VersionHostnames.Hostnames?
        @Named("propertyId")
        public var propertyId: String?
        @Named("propertyVersion")
        public var propertyVersion: Int64?
        @Named("propertyName")
        public var propertyName: String?
        @Named("validateHostnames")
        public var validateHostnames: Bool?

        public init(
            accountId: String? = nil,
            contractId: String? = nil,
            etag: String? = nil,
            groupId: String? = nil,
            hostnames: Akamai.PropertyManager.VersionHostnames.Hostnames? = nil,
            propertyId: String? = nil,
            propertyVersion: Int64? = nil,
            propertyName: String? = nil,
            validateHostnames: Bool? = nil
        ) {
            self.accountId = accountId
            self.contractId = contractId
            self.etag = etag
            self.groupId = groupId
            self.hostnames = hostnames
            self.propertyId = propertyId
            self.propertyVersion = propertyVersion
            self.propertyName = propertyName
            self.validateHostnames = validateHostnames
        }
    }
}

extension Akamai.PropertyManager.VersionHostnames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hostnames: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.VersionHostname]?

        public init(items: [Akamai.PropertyManager.VersionHostname]? = nil) {
            self.items = items
        }
    }
}
