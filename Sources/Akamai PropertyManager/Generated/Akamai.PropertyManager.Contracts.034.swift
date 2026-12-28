public import Akamai_PropertyManager_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AkamaiPropertyManagerContracts.API.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hostnames: Hostnames.Interface, Sendable {
        public protocol Interface {
            var diff: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff { get }
            func list(
                propertyId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyHostnames
            func update(
                propertyId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.UpdateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Hostnames.Reply.UpdateHeaders, Akamai.PropertyManager.HostnameBucketChange>
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "hostnames"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "papi/v1/properties"
        \.propertyId
        "hostnames"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.UpdateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Hostnames.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.HostnameBucketChange.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Hostnames.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Akamai.PropertyManager.HostnameBucketChange.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var sort: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery.Sort?
        public var hostname: String?
        @Named("cnameTo")
        public var cnameTo: String?
        public var network: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery.Network?
        @Named("includeCertStatus")
        public var includeCertStatus: Bool?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(
            offset: Int64? = nil,
            limit: Int64? = nil,
            sort: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery.Sort? = nil,
            hostname: String? = nil,
            cnameTo: String? = nil,
            network: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery.Network? = nil,
            includeCertStatus: Bool? = nil,
            contractId: String? = nil,
            groupId: String? = nil,
            accountSwitchKey: String? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.sort = sort
            self.hostname = hostname
            self.cnameTo = cnameTo
            self.network = network
            self.includeCertStatus = includeCertStatus
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var network: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Network
        public var add: [AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add]?
        public var note: String?
        @Named("notifyEmails")
        public var notifyEmails: [String]?
        public var remove: [String]?

        public init(
            network: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Network,
            add: [AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add]? = nil,
            note: String? = nil,
            notifyEmails: [String]? = nil,
            remove: [String]? = nil
        ) {
            self.network = network
            self.add = add
            self.note = note
            self.notifyEmails = notifyEmails
            self.remove = remove
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xLimitDefaultCertsPerContractLimit: String?
        public var xLimitDefaultCertsPerContractRemaining: String?
        public var xLimitHostsPerAccountLimit: String?
        public var xLimitHostsPerAccountRemaining: String?
        public var xLimitHostsPerPropertyLimit: String?
        public var xLimitHostsPerPropertyRemaining: String?

        public init(
            xLimitDefaultCertsPerContractLimit: String? = nil,
            xLimitDefaultCertsPerContractRemaining: String? = nil,
            xLimitHostsPerAccountLimit: String? = nil,
            xLimitHostsPerAccountRemaining: String? = nil,
            xLimitHostsPerPropertyLimit: String? = nil,
            xLimitHostsPerPropertyRemaining: String? = nil
        ) {
            self.xLimitDefaultCertsPerContractLimit = xLimitDefaultCertsPerContractLimit
            self.xLimitDefaultCertsPerContractRemaining = xLimitDefaultCertsPerContractRemaining
            self.xLimitHostsPerAccountLimit = xLimitHostsPerAccountLimit
            self.xLimitHostsPerAccountRemaining = xLimitHostsPerAccountRemaining
            self.xLimitHostsPerPropertyLimit = xLimitHostsPerPropertyLimit
            self.xLimitHostsPerPropertyRemaining = xLimitHostsPerPropertyRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery.Network {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostnameA = "hostname:a"
        case hostnameD = "hostname:d"
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.ListQuery {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case production = "PRODUCTION"
        case staging = "STAGING"
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add.CertProvisioningType {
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

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add.CnameType {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add {
    public enum CertProvisioningType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpsManaged
        case `default`
        case ccm
        case other(String)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add {
    public enum CnameType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case edgeHostname = "EDGE_HOSTNAME"
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Network {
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

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        @Named("certProvisioningType")
        public var certProvisioningType: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add.CertProvisioningType
        @Named("cnameFrom")
        public var cnameFrom: String
        @Named("cnameType")
        public let cnameType: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add.CnameType
        @Named("edgeHostnameId")
        public var edgeHostnameId: String

        public init(certProvisioningType: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add.CertProvisioningType, cnameFrom: String, edgeHostnameId: String) {
            self.certProvisioningType = certProvisioningType
            self.cnameFrom = cnameFrom
            self.edgeHostnameId = edgeHostnameId
            self.cnameType = .edgeHostname
        }

        private init(
            certProvisioningType: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add.CertProvisioningType,
            cnameFrom: String,
            cnameType: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update.Add.CnameType,
            edgeHostnameId: String
        ) {
            self.certProvisioningType = certProvisioningType
            self.cnameFrom = cnameFrom
            self.cnameType = cnameType
            self.edgeHostnameId = edgeHostnameId
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Request.Update {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Reply.UpdateHeaders {
    public static var names: [String] {
        [
            "X-Limit-Default-Certs-Per-Contract-Limit",
            "X-Limit-Default-Certs-Per-Contract-Remaining",
            "X-Limit-Hosts-Per-Account-Limit",
            "X-Limit-Hosts-Per-Account-Remaining",
            "X-Limit-Hosts-Per-Property-Limit",
            "X-Limit-Hosts-Per-Property-Remaining",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            xLimitDefaultCertsPerContractLimit: values.xLimitDefaultCertsPerContractLimit,
            xLimitDefaultCertsPerContractRemaining: values.xLimitDefaultCertsPerContractRemaining,
            xLimitHostsPerAccountLimit: values.xLimitHostsPerAccountLimit,
            xLimitHostsPerAccountRemaining: values.xLimitHostsPerAccountRemaining,
            xLimitHostsPerPropertyLimit: values.xLimitHostsPerPropertyLimit,
            xLimitHostsPerPropertyRemaining: values.xLimitHostsPerPropertyRemaining
        )
    }

    public var values: Values {
        .init(
            xLimitDefaultCertsPerContractLimit: xLimitDefaultCertsPerContractLimit,
            xLimitDefaultCertsPerContractRemaining: xLimitDefaultCertsPerContractRemaining,
            xLimitHostsPerAccountLimit: xLimitHostsPerAccountLimit,
            xLimitHostsPerAccountRemaining: xLimitHostsPerAccountRemaining,
            xLimitHostsPerPropertyLimit: xLimitHostsPerPropertyLimit,
            xLimitHostsPerPropertyRemaining: xLimitHostsPerPropertyRemaining
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Limit-Default-Certs-Per-Contract-Limit")
        public var xLimitDefaultCertsPerContractLimit: String?
        @Named("X-Limit-Default-Certs-Per-Contract-Remaining")
        public var xLimitDefaultCertsPerContractRemaining: String?
        @Named("X-Limit-Hosts-Per-Account-Limit")
        public var xLimitHostsPerAccountLimit: String?
        @Named("X-Limit-Hosts-Per-Account-Remaining")
        public var xLimitHostsPerAccountRemaining: String?
        @Named("X-Limit-Hosts-Per-Property-Limit")
        public var xLimitHostsPerPropertyLimit: String?
        @Named("X-Limit-Hosts-Per-Property-Remaining")
        public var xLimitHostsPerPropertyRemaining: String?

        public init(
            xLimitDefaultCertsPerContractLimit: String? = nil,
            xLimitDefaultCertsPerContractRemaining: String? = nil,
            xLimitHostsPerAccountLimit: String? = nil,
            xLimitHostsPerAccountRemaining: String? = nil,
            xLimitHostsPerPropertyLimit: String? = nil,
            xLimitHostsPerPropertyRemaining: String? = nil
        ) {
            self.xLimitDefaultCertsPerContractLimit = xLimitDefaultCertsPerContractLimit
            self.xLimitDefaultCertsPerContractRemaining = xLimitDefaultCertsPerContractRemaining
            self.xLimitHostsPerAccountLimit = xLimitHostsPerAccountLimit
            self.xLimitHostsPerAccountRemaining = xLimitHostsPerAccountRemaining
            self.xLimitHostsPerPropertyLimit = xLimitHostsPerPropertyLimit
            self.xLimitHostsPerPropertyRemaining = xLimitHostsPerPropertyRemaining
        }
    }
}
