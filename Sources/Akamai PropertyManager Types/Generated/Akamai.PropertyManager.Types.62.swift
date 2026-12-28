import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Property: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("assetId")
        public var assetId: String
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        @Named("propertyId")
        public var propertyId: String
        @Named("propertyName")
        public var propertyName: String
        @Named("latestVersion")
        public var latestVersion: Int64?
        public var note: String?
        @Named("productId")
        public var productId: String?
        @Named("productionVersion")
        public var productionVersion: Int64?
        @Named("propertyType")
        public var propertyType: Akamai.PropertyManager.Property.PropertyType?
        @Named("ruleFormat")
        public var ruleFormat: String?
        @Named("stagingVersion")
        public var stagingVersion: Int64?

        public init(
            accountId: String,
            assetId: String,
            contractId: String,
            groupId: String,
            propertyId: String,
            propertyName: String,
            latestVersion: Int64? = nil,
            note: String? = nil,
            productId: String? = nil,
            productionVersion: Int64? = nil,
            propertyType: Akamai.PropertyManager.Property.PropertyType? = nil,
            ruleFormat: String? = nil,
            stagingVersion: Int64? = nil
        ) {
            self.accountId = accountId
            self.assetId = assetId
            self.contractId = contractId
            self.groupId = groupId
            self.propertyId = propertyId
            self.propertyName = propertyName
            self.latestVersion = latestVersion
            self.note = note
            self.productId = productId
            self.productionVersion = productionVersion
            self.propertyType = propertyType
            self.ruleFormat = ruleFormat
            self.stagingVersion = stagingVersion
        }
    }
}

extension Akamai.PropertyManager.Property.PropertyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HOSTNAME_BUCKET": .hostnameBucket
            case "TRADITIONAL": .traditional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hostnameBucket: "HOSTNAME_BUCKET"
        case .traditional: "TRADITIONAL"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.Property {
    public enum PropertyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostnameBucket
        case traditional
        case other(String)
    }
}
