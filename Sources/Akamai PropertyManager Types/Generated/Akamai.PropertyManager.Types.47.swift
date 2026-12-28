import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contract: Hashable, Sendable, JSON.Coded {
        @Named("contractId")
        public var contractId: String
        @Named("contractTypeName")
        public var contractTypeName: Akamai.PropertyManager.Contract.ContractTypeName

        public init(contractId: String, contractTypeName: Akamai.PropertyManager.Contract.ContractTypeName) {
            self.contractId = contractId
            self.contractTypeName = contractTypeName
        }
    }
}

extension Akamai.PropertyManager.Contract.ContractTypeName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AKAMAI_INTERNAL": .akamaiInternal
            case "DIRECT_CUSTOMER": .directCustomer
            case "INDIRECT_CUSTOMER": .indirectCustomer
            case "PARENT_CUSTOMER": .parentCustomer
            case "REFERRAL_PARTNER": .referralPartner
            case "TIER_1_RESELLER": .tier1Reseller
            case "VAR_CUSTOMER": .varCustomer
            case "VALUE_ADDED_RESELLER": .valueAddedReseller
            case "PARTNER": .partner
            case "PORTAL_PARTNER": .portalPartner
            case "STREAMING_RESELLER": .streamingReseller
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .akamaiInternal: "AKAMAI_INTERNAL"
        case .directCustomer: "DIRECT_CUSTOMER"
        case .indirectCustomer: "INDIRECT_CUSTOMER"
        case .parentCustomer: "PARENT_CUSTOMER"
        case .referralPartner: "REFERRAL_PARTNER"
        case .tier1Reseller: "TIER_1_RESELLER"
        case .varCustomer: "VAR_CUSTOMER"
        case .valueAddedReseller: "VALUE_ADDED_RESELLER"
        case .partner: "PARTNER"
        case .portalPartner: "PORTAL_PARTNER"
        case .streamingReseller: "STREAMING_RESELLER"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.Contract {
    public enum ContractTypeName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case akamaiInternal
        case directCustomer
        case indirectCustomer
        case parentCustomer
        case referralPartner
        case tier1Reseller
        case varCustomer
        case valueAddedReseller
        case partner
        case portalPartner
        case streamingReseller
        case unknown
        case other(String)
    }
}
