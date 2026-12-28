import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostnameDifference: Hashable, Sendable, JSON.Coded {
        @Named("cnameFrom")
        public var cnameFrom: String
        @Named("productionCertType")
        public var productionCertType: Akamai.PropertyManager.HostnameDifference.ProductionCertType?
        @Named("productionCnameTo")
        public var productionCnameTo: String?
        @Named("productionCnameType")
        public var productionCnameType: Akamai.PropertyManager.HostnameDifference.ProductionCnameType?
        @Named("productionEdgeHostnameId")
        public var productionEdgeHostnameId: String?
        @Named("stagingCertType")
        public var stagingCertType: Akamai.PropertyManager.HostnameDifference.StagingCertType?
        @Named("stagingCnameTo")
        public var stagingCnameTo: String?
        @Named("stagingCnameType")
        public var stagingCnameType: Akamai.PropertyManager.HostnameDifference.StagingCnameType?
        @Named("stagingEdgeHostnameId")
        public var stagingEdgeHostnameId: String?
        @Named("stagingCertProvisioningType")
        public var stagingCertProvisioningType: Akamai.PropertyManager.HostnameDifference.StagingCertProvisioningType?
        @Named("productionCertProvisioningType")
        public var productionCertProvisioningType: Akamai.PropertyManager.HostnameDifference.ProductionCertProvisioningType?

        public init(
            cnameFrom: String,
            productionCertType: Akamai.PropertyManager.HostnameDifference.ProductionCertType? = nil,
            productionCnameTo: String? = nil,
            productionCnameType: Akamai.PropertyManager.HostnameDifference.ProductionCnameType? = nil,
            productionEdgeHostnameId: String? = nil,
            stagingCertType: Akamai.PropertyManager.HostnameDifference.StagingCertType? = nil,
            stagingCnameTo: String? = nil,
            stagingCnameType: Akamai.PropertyManager.HostnameDifference.StagingCnameType? = nil,
            stagingEdgeHostnameId: String? = nil,
            stagingCertProvisioningType: Akamai.PropertyManager.HostnameDifference.StagingCertProvisioningType? = nil,
            productionCertProvisioningType: Akamai.PropertyManager.HostnameDifference.ProductionCertProvisioningType? = nil
        ) {
            self.cnameFrom = cnameFrom
            self.productionCertType = productionCertType
            self.productionCnameTo = productionCnameTo
            self.productionCnameType = productionCnameType
            self.productionEdgeHostnameId = productionEdgeHostnameId
            self.stagingCertType = stagingCertType
            self.stagingCnameTo = stagingCnameTo
            self.stagingCnameType = stagingCnameType
            self.stagingEdgeHostnameId = stagingEdgeHostnameId
            self.stagingCertProvisioningType = stagingCertProvisioningType
            self.productionCertProvisioningType = productionCertProvisioningType
        }
    }
}

extension Akamai.PropertyManager.HostnameDifference.ProductionCertType {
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

extension Akamai.PropertyManager.HostnameDifference.ProductionCnameType {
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

extension Akamai.PropertyManager.HostnameDifference.StagingCertType {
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

extension Akamai.PropertyManager.HostnameDifference.StagingCnameType {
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

extension Akamai.PropertyManager.HostnameDifference.StagingCertProvisioningType {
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

extension Akamai.PropertyManager.HostnameDifference.ProductionCertProvisioningType {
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

extension Akamai.PropertyManager.HostnameDifference {
    public enum ProductionCertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameDifference {
    public enum ProductionCnameType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case edgeHostname
        case custom
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameDifference {
    public enum StagingCertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameDifference {
    public enum StagingCnameType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case edgeHostname
        case custom
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameDifference {
    public enum StagingCertProvisioningType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameDifference {
    public enum ProductionCertProvisioningType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}
