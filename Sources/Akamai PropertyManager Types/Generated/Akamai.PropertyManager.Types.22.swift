import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludeVersions: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("assetId")
        public var assetId: String?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("includeId")
        public var includeId: String?
        @Named("includeName")
        public var includeName: String?
        @Named("includeType")
        public var includeType: Akamai.PropertyManager.IncludeVersions.IncludeType?
        public var versions: Akamai.PropertyManager.IncludeVersions.Versions?

        public init(
            accountId: String? = nil,
            assetId: String? = nil,
            contractId: String? = nil,
            groupId: String? = nil,
            includeId: String? = nil,
            includeName: String? = nil,
            includeType: Akamai.PropertyManager.IncludeVersions.IncludeType? = nil,
            versions: Akamai.PropertyManager.IncludeVersions.Versions? = nil
        ) {
            self.accountId = accountId
            self.assetId = assetId
            self.contractId = contractId
            self.groupId = groupId
            self.includeId = includeId
            self.includeName = includeName
            self.includeType = includeType
            self.versions = versions
        }
    }
}

extension Akamai.PropertyManager.IncludeVersions.IncludeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMON_SETTINGS": .commonSettings
            case "MICROSERVICES": .microservices
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commonSettings: "COMMON_SETTINGS"
        case .microservices: "MICROSERVICES"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.IncludeVersions {
    public enum IncludeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commonSettings
        case microservices
        case other(String)
    }
}

extension Akamai.PropertyManager.IncludeVersions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.IncludeVersion]?

        public init(items: [Akamai.PropertyManager.IncludeVersion]? = nil) {
            self.items = items
        }
    }
}
