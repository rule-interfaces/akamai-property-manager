import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyVersions: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("assetId")
        public var assetId: String?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("propertyId")
        public var propertyId: String?
        @Named("propertyName")
        public var propertyName: String?
        public var versions: Akamai.PropertyManager.PropertyVersions.Versions?
        @Named("propertyType")
        public var propertyType: Akamai.PropertyManager.PropertyVersions.PropertyType?

        public init(
            accountId: String? = nil,
            assetId: String? = nil,
            contractId: String? = nil,
            groupId: String? = nil,
            propertyId: String? = nil,
            propertyName: String? = nil,
            versions: Akamai.PropertyManager.PropertyVersions.Versions? = nil,
            propertyType: Akamai.PropertyManager.PropertyVersions.PropertyType? = nil
        ) {
            self.accountId = accountId
            self.assetId = assetId
            self.contractId = contractId
            self.groupId = groupId
            self.propertyId = propertyId
            self.propertyName = propertyName
            self.versions = versions
            self.propertyType = propertyType
        }
    }
}

extension Akamai.PropertyManager.PropertyVersions.PropertyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRADITIONAL": .traditional
            case "HOSTNAME_BUCKET": .hostnameBucket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .traditional: "TRADITIONAL"
        case .hostnameBucket: "HOSTNAME_BUCKET"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.PropertyVersions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.PropertyVersion]?

        public init(items: [Akamai.PropertyManager.PropertyVersion]? = nil) {
            self.items = items
        }
    }
}

extension Akamai.PropertyManager.PropertyVersions {
    public enum PropertyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case traditional
        case hostnameBucket
        case other(String)
    }
}
