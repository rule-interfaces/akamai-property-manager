public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostnameChange: Hashable, Sendable, JSON.Coded {
        public var action: Akamai.PropertyManager.HostnameChange.Action
        @Named("certProvisioningType")
        public var certProvisioningType: Akamai.PropertyManager.HostnameChange.CertProvisioningType
        @Named("contractId")
        public var contractId: String
        @Named("edgeHostnameId")
        public var edgeHostnameId: String
        @Named("groupId")
        public var groupId: String
        @Named("propertyId")
        public var propertyId: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: String
        @Named("cnameTo")
        public var cnameTo: String?
        public var network: Akamai.PropertyManager.HostnameChange.Network?

        public init(
            action: Akamai.PropertyManager.HostnameChange.Action,
            certProvisioningType: Akamai.PropertyManager.HostnameChange.CertProvisioningType,
            contractId: String,
            edgeHostnameId: String,
            groupId: String,
            propertyId: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: String,
            cnameTo: String? = nil,
            network: Akamai.PropertyManager.HostnameChange.Network? = nil
        ) {
            self.action = action
            self.certProvisioningType = certProvisioningType
            self.contractId = contractId
            self.edgeHostnameId = edgeHostnameId
            self.groupId = groupId
            self.propertyId = propertyId
            self.timestamp = timestamp
            self.user = user
            self.cnameTo = cnameTo
            self.network = network
        }
    }
}

extension Akamai.PropertyManager.HostnameChange.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "ACTIVATE": .activate
            case "REMOVE": .remove
            case "DEACTIVATE": .deactivate
            case "MOVE": .move
            case "MODIFY": .modify
            case "ABORTED": .aborted
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .activate: "ACTIVATE"
        case .remove: "REMOVE"
        case .deactivate: "DEACTIVATE"
        case .move: "MOVE"
        case .modify: "MODIFY"
        case .aborted: "ABORTED"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.HostnameChange.CertProvisioningType {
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

extension Akamai.PropertyManager.HostnameChange.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STAGING": .staging
            case "PRODUCTION": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .staging: "STAGING"
        case .production: "PRODUCTION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.HostnameChange {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case activate
        case remove
        case deactivate
        case move
        case modify
        case aborted
        case error
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameChange {
    public enum CertProvisioningType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}

extension Akamai.PropertyManager.HostnameChange {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}
