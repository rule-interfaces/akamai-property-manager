import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Include: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("assetId")
        public var assetId: String
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        @Named("latestVersion")
        public var latestVersion: Int64
        @Named("includeId")
        public var includeId: String?
        @Named("includeName")
        public var includeName: String?
        @Named("includeType")
        public var includeType: Akamai.PropertyManager.Include.IncludeType?
        public var note: String?
        @Named("productionVersion")
        public var productionVersion: Int64?
        @Named("propertyType")
        public var propertyType: Akamai.PropertyManager.Include.PropertyType?
        @Named("stagingVersion")
        public var stagingVersion: Int64?

        public init(
            accountId: String,
            assetId: String,
            contractId: String,
            groupId: String,
            latestVersion: Int64,
            includeId: String? = nil,
            includeName: String? = nil,
            includeType: Akamai.PropertyManager.Include.IncludeType? = nil,
            note: String? = nil,
            productionVersion: Int64? = nil,
            propertyType: Akamai.PropertyManager.Include.PropertyType? = nil,
            stagingVersion: Int64? = nil
        ) {
            self.accountId = accountId
            self.assetId = assetId
            self.contractId = contractId
            self.groupId = groupId
            self.latestVersion = latestVersion
            self.includeId = includeId
            self.includeName = includeName
            self.includeType = includeType
            self.note = note
            self.productionVersion = productionVersion
            self.propertyType = propertyType
            self.stagingVersion = stagingVersion
        }
    }
}

extension Akamai.PropertyManager.Include.IncludeType {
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

extension Akamai.PropertyManager.Include.PropertyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRADITIONAL": .traditional
            case "HOSTNAME_BUCKET": .hostnameBucket
            case "INCLUDE": .include
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .traditional: "TRADITIONAL"
        case .hostnameBucket: "HOSTNAME_BUCKET"
        case .include: "INCLUDE"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.Include {
    public enum IncludeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commonSettings
        case microservices
        case other(String)
    }
}

extension Akamai.PropertyManager.Include {
    public enum PropertyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case traditional
        case hostnameBucket
        case include
        case other(String)
    }
}
