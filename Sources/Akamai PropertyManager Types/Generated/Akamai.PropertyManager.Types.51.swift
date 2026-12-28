import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EdgeHostname: Hashable, Sendable, JSON.Coded {
        @Named("domainPrefix")
        public var domainPrefix: String
        @Named("domainSuffix")
        public var domainSuffix: String
        @Named("edgeHostnameDomain")
        public var edgeHostnameDomain: String
        @Named("edgeHostnameId")
        public var edgeHostnameId: String
        @Named("ipVersionBehavior")
        public var ipVersionBehavior: Akamai.PropertyManager.EdgeHostname.IpVersionBehavior
        @Named("productId")
        public var productId: String
        public var secure: Bool
        @Named("mappingBehaviors")
        public var mappingBehaviors: [Akamai.PropertyManager.EdgeHostname.MappingBehaviors]?
        public var status: String?
        @Named("useCases")
        public var useCases: [Akamai.PropertyManager.UseCase]?
        @Named("httpsServiceBinding")
        public var httpsServiceBinding: String?
        @Named("mapDetails:serialNumber")
        public var mapDetailsSerialNumber: Int64?
        @Named("mapDetails:slotNumber")
        public var mapDetailsSlotNumber: Int64?
        @Named("mapDetails:mapDomain")
        public var mapDetailsMapDomain: String?
        @Named("deliveryPolicy")
        public var deliveryPolicy: Akamai.PropertyManager.EdgeHostname.DeliveryPolicy?

        public init(
            domainPrefix: String,
            domainSuffix: String,
            edgeHostnameDomain: String,
            edgeHostnameId: String,
            ipVersionBehavior: Akamai.PropertyManager.EdgeHostname.IpVersionBehavior,
            productId: String,
            secure: Bool,
            mappingBehaviors: [Akamai.PropertyManager.EdgeHostname.MappingBehaviors]? = nil,
            status: String? = nil,
            useCases: [Akamai.PropertyManager.UseCase]? = nil,
            httpsServiceBinding: String? = nil,
            mapDetailsSerialNumber: Int64? = nil,
            mapDetailsSlotNumber: Int64? = nil,
            mapDetailsMapDomain: String? = nil,
            deliveryPolicy: Akamai.PropertyManager.EdgeHostname.DeliveryPolicy? = nil
        ) {
            self.domainPrefix = domainPrefix
            self.domainSuffix = domainSuffix
            self.edgeHostnameDomain = edgeHostnameDomain
            self.edgeHostnameId = edgeHostnameId
            self.ipVersionBehavior = ipVersionBehavior
            self.productId = productId
            self.secure = secure
            self.mappingBehaviors = mappingBehaviors
            self.status = status
            self.useCases = useCases
            self.httpsServiceBinding = httpsServiceBinding
            self.mapDetailsSerialNumber = mapDetailsSerialNumber
            self.mapDetailsSlotNumber = mapDetailsSlotNumber
            self.mapDetailsMapDomain = mapDetailsMapDomain
            self.deliveryPolicy = deliveryPolicy
        }
    }
}

extension Akamai.PropertyManager.EdgeHostname.IpVersionBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IPV4": .ipv4
            case "IPV6_COMPLIANCE": .ipv6Compliance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ipv4: "IPV4"
        case .ipv6Compliance: "IPV6_COMPLIANCE"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.EdgeHostname.MappingBehaviors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("optionName")
        public var optionName: String
        @Named("optionValue")
        public var optionValue: [String]

        public init(optionName: String, optionValue: [String]) {
            self.optionName = optionName
            self.optionValue = optionValue
        }
    }
}

extension Akamai.PropertyManager.EdgeHostname.DeliveryPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyAttributes: Hashable, Sendable, JSON.Coded {
        @Named("attributeType")
        public var attributeType: String?
        public var code: String?
        public var name: String?

        public init(attributeType: String? = nil, code: String? = nil, name: String? = nil) {
            self.attributeType = attributeType
            self.code = code
            self.name = name
        }
    }
}

extension Akamai.PropertyManager.EdgeHostname {
    public enum IpVersionBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipv4
        case ipv6Compliance
        case other(String)
    }
}

extension Akamai.PropertyManager.EdgeHostname {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingBehaviors: Hashable, Sendable, JSON.Coded {
        public var options: [Akamai.PropertyManager.EdgeHostname.MappingBehaviors.Options]
        @Named("behaviorName")
        public var behaviorName: String

        public init(options: [Akamai.PropertyManager.EdgeHostname.MappingBehaviors.Options], behaviorName: String) {
            self.options = options
            self.behaviorName = behaviorName
        }
    }
}

extension Akamai.PropertyManager.EdgeHostname {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryPolicy: Hashable, Sendable, JSON.Coded {
        @Named("policyType")
        public var policyType: String?
        @Named("policyAttributes")
        public var policyAttributes: [Akamai.PropertyManager.EdgeHostname.DeliveryPolicy.PolicyAttributes]?

        public init(policyType: String? = nil, policyAttributes: [Akamai.PropertyManager.EdgeHostname.DeliveryPolicy.PolicyAttributes]? = nil) {
            self.policyType = policyType
            self.policyAttributes = policyAttributes
        }
    }
}
