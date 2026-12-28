import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHostname: Hashable, Sendable, JSON.Coded {
        @Named("cnameFrom")
        public var cnameFrom: String?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("propertyId")
        public var propertyId: String?
        @Named("propertyName")
        public var propertyName: String?
        @Named("propertyType")
        public var propertyType: Akamai.PropertyManager.AccountHostname.PropertyType?
        @Named("stagingCertType")
        public var stagingCertType: Akamai.PropertyManager.AccountHostname.StagingCertType?
        @Named("stagingCnameTo")
        public var stagingCnameTo: String?
        @Named("stagingCnameType")
        public var stagingCnameType: Akamai.PropertyManager.AccountHostname.StagingCnameType?
        @Named("stagingEdgeHostnameId")
        public var stagingEdgeHostnameId: String?
        @Named("productionCertType")
        public var productionCertType: Akamai.PropertyManager.AccountHostname.ProductionCertType?
        @Named("productionCnameTo")
        public var productionCnameTo: String?
        @Named("productionCnameType")
        public var productionCnameType: Akamai.PropertyManager.AccountHostname.ProductionCnameType?
        @Named("productionEdgeHostnameId")
        public var productionEdgeHostnameId: String?
        @Named("latestVersion")
        public var latestVersion: Int64?
        @Named("stagingProductId")
        public var stagingProductId: String?
        @Named("productionProductId")
        public var productionProductId: String?

        public init(
            cnameFrom: String? = nil,
            contractId: String? = nil,
            groupId: String? = nil,
            propertyId: String? = nil,
            propertyName: String? = nil,
            propertyType: Akamai.PropertyManager.AccountHostname.PropertyType? = nil,
            stagingCertType: Akamai.PropertyManager.AccountHostname.StagingCertType? = nil,
            stagingCnameTo: String? = nil,
            stagingCnameType: Akamai.PropertyManager.AccountHostname.StagingCnameType? = nil,
            stagingEdgeHostnameId: String? = nil,
            productionCertType: Akamai.PropertyManager.AccountHostname.ProductionCertType? = nil,
            productionCnameTo: String? = nil,
            productionCnameType: Akamai.PropertyManager.AccountHostname.ProductionCnameType? = nil,
            productionEdgeHostnameId: String? = nil,
            latestVersion: Int64? = nil,
            stagingProductId: String? = nil,
            productionProductId: String? = nil
        ) {
            self.cnameFrom = cnameFrom
            self.contractId = contractId
            self.groupId = groupId
            self.propertyId = propertyId
            self.propertyName = propertyName
            self.propertyType = propertyType
            self.stagingCertType = stagingCertType
            self.stagingCnameTo = stagingCnameTo
            self.stagingCnameType = stagingCnameType
            self.stagingEdgeHostnameId = stagingEdgeHostnameId
            self.productionCertType = productionCertType
            self.productionCnameTo = productionCnameTo
            self.productionCnameType = productionCnameType
            self.productionEdgeHostnameId = productionEdgeHostnameId
            self.latestVersion = latestVersion
            self.stagingProductId = stagingProductId
            self.productionProductId = productionProductId
        }
    }
}

extension Akamai.PropertyManager.AccountHostname.PropertyType {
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

extension Akamai.PropertyManager.AccountHostname.StagingCertType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CPS_MANAGED": .cpsManaged
            case "DEFAULT": .`default`
            case "CCM": .ccm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cpsManaged: "CPS_MANAGED"
        case .`default`: "DEFAULT"
        case .ccm: "CCM"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.AccountHostname.StagingCnameType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EDGE_HOSTNAME": .edgeHostname
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .edgeHostname: "EDGE_HOSTNAME"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.AccountHostname.ProductionCertType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CPS_MANAGED": .cpsManaged
            case "DEFAULT": .`default`
            case "CCM": .ccm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cpsManaged: "CPS_MANAGED"
        case .`default`: "DEFAULT"
        case .ccm: "CCM"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.AccountHostname.ProductionCnameType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EDGE_HOSTNAME": .edgeHostname
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .edgeHostname: "EDGE_HOSTNAME"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.AccountHostname {
    public enum PropertyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostnameBucket
        case traditional
        case other(String)
    }
}

extension Akamai.PropertyManager.AccountHostname {
    public enum StagingCertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}

extension Akamai.PropertyManager.AccountHostname {
    public enum StagingCnameType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case edgeHostname
        case custom
        case other(String)
    }
}

extension Akamai.PropertyManager.AccountHostname {
    public enum ProductionCertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}

extension Akamai.PropertyManager.AccountHostname {
    public enum ProductionCnameType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case edgeHostname
        case custom
        case other(String)
    }
}
