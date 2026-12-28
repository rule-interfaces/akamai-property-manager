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

extension AkamaiPropertyManagerContracts.API.Properties.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hostnames: Hostnames.Interface, Sendable {
        public protocol Interface {
            func list(
                propertyId: String,
                propertyVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ListHeaders, Akamai.PropertyManager.VersionHostnames>
            func replace(
                propertyId: String,
                propertyVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceQuery,
                _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceHeaders,
                _ request: [Akamai.PropertyManager.HostnameAssignment]
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ReplaceHeaders, Akamai.PropertyManager.VersionHostnames>
            func update(
                propertyId: String,
                propertyVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateQuery,
                _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateHeaders,
                _ request: AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.Update
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.UpdateHeaders, Akamai.PropertyManager.VersionHostnames>
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "versions"
        \.propertyVersion
        "hostnames"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ListHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.VersionHostnames.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Akamai.PropertyManager.VersionHostnames.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "papi/v1/properties"
        \.propertyId
        "versions"
        \.propertyVersion
        "hostnames"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceQuery.self)
        HTTP.Header.record(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceHeaders.self)
        HTTP.Body.json([Akamai.PropertyManager.HostnameAssignment].self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.VersionHostnames.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ReplaceHeaders.self),
                HTTP.Reply.JSON(Akamai.PropertyManager.VersionHostnames.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "papi/v1/properties"
        \.propertyId
        "versions"
        \.propertyVersion
        "hostnames"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateQuery.self)
        HTTP.Header.record(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateHeaders.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.VersionHostnames.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Akamai.PropertyManager.VersionHostnames.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("validateHostnames")
        public var validateHostnames: Bool?
        @Named("includeCertStatus")
        public var includeCertStatus: Bool?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String? = nil, groupId: String? = nil, validateHostnames: Bool? = nil, includeCertStatus: Bool? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.validateHostnames = validateHostnames
            self.includeCertStatus = includeCertStatus
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("validateHostnames")
        public var validateHostnames: Bool?
        @Named("includeCertStatus")
        public var includeCertStatus: Bool?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String? = nil, groupId: String? = nil, validateHostnames: Bool? = nil, includeCertStatus: Bool? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.validateHostnames = validateHostnames
            self.includeCertStatus = includeCertStatus
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("validateHostnames")
        public var validateHostnames: Bool?
        @Named("includeCertStatus")
        public var includeCertStatus: Bool?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String? = nil, groupId: String? = nil, validateHostnames: Bool? = nil, includeCertStatus: Bool? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.validateHostnames = validateHostnames
            self.includeCertStatus = includeCertStatus
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var add: [Akamai.PropertyManager.HostnameAssignment]?
        public var remove: [String]?

        public init(add: [Akamai.PropertyManager.HostnameAssignment]? = nil, remove: [String]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xLimitHostsPerPropertyLimit: String?
        public var xLimitHostsPerPropertyRemaining: String?

        public init(eTag: String? = nil, xLimitHostsPerPropertyLimit: String? = nil, xLimitHostsPerPropertyRemaining: String? = nil) {
            self.eTag = eTag
            self.xLimitHostsPerPropertyLimit = xLimitHostsPerPropertyLimit
            self.xLimitHostsPerPropertyRemaining = xLimitHostsPerPropertyRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xLimitDefaultCertsPerContractLimit: String?
        public var xLimitDefaultCertsPerContractRemaining: String?
        public var xLimitHostsPerPropertyLimit: String?
        public var xLimitHostsPerPropertyRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitDefaultCertsPerContractLimit: String? = nil,
            xLimitDefaultCertsPerContractRemaining: String? = nil,
            xLimitHostsPerPropertyLimit: String? = nil,
            xLimitHostsPerPropertyRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitDefaultCertsPerContractLimit = xLimitDefaultCertsPerContractLimit
            self.xLimitDefaultCertsPerContractRemaining = xLimitDefaultCertsPerContractRemaining
            self.xLimitHostsPerPropertyLimit = xLimitHostsPerPropertyLimit
            self.xLimitHostsPerPropertyRemaining = xLimitHostsPerPropertyRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xLimitDefaultCertsPerContractLimit: String?
        public var xLimitDefaultCertsPerContractRemaining: String?
        public var xLimitHostsPerPropertyLimit: String?
        public var xLimitHostsPerPropertyRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitDefaultCertsPerContractLimit: String? = nil,
            xLimitDefaultCertsPerContractRemaining: String? = nil,
            xLimitHostsPerPropertyLimit: String? = nil,
            xLimitHostsPerPropertyRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitDefaultCertsPerContractLimit = xLimitDefaultCertsPerContractLimit
            self.xLimitDefaultCertsPerContractRemaining = xLimitDefaultCertsPerContractRemaining
            self.xLimitHostsPerPropertyLimit = xLimitHostsPerPropertyLimit
            self.xLimitHostsPerPropertyRemaining = xLimitHostsPerPropertyRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ListHeaders {
    public static var names: [String] { ["ETag", "X-Limit-Hosts-Per-Property-Limit", "X-Limit-Hosts-Per-Property-Remaining"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xLimitHostsPerPropertyLimit: values.xLimitHostsPerPropertyLimit, xLimitHostsPerPropertyRemaining: values.xLimitHostsPerPropertyRemaining)
    }

    public var values: Values { .init(eTag: eTag, xLimitHostsPerPropertyLimit: xLimitHostsPerPropertyLimit, xLimitHostsPerPropertyRemaining: xLimitHostsPerPropertyRemaining) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Limit-Hosts-Per-Property-Limit")
        public var xLimitHostsPerPropertyLimit: String?
        @Named("X-Limit-Hosts-Per-Property-Remaining")
        public var xLimitHostsPerPropertyRemaining: String?

        public init(eTag: String? = nil, xLimitHostsPerPropertyLimit: String? = nil, xLimitHostsPerPropertyRemaining: String? = nil) {
            self.eTag = eTag
            self.xLimitHostsPerPropertyLimit = xLimitHostsPerPropertyLimit
            self.xLimitHostsPerPropertyRemaining = xLimitHostsPerPropertyRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ReplaceHeaders {
    public static var names: [String] {
        ["ETag", "X-Limit-Default-Certs-Per-Contract-Limit", "X-Limit-Default-Certs-Per-Contract-Remaining", "X-Limit-Hosts-Per-Property-Limit", "X-Limit-Hosts-Per-Property-Remaining"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            eTag: values.eTag,
            xLimitDefaultCertsPerContractLimit: values.xLimitDefaultCertsPerContractLimit,
            xLimitDefaultCertsPerContractRemaining: values.xLimitDefaultCertsPerContractRemaining,
            xLimitHostsPerPropertyLimit: values.xLimitHostsPerPropertyLimit,
            xLimitHostsPerPropertyRemaining: values.xLimitHostsPerPropertyRemaining
        )
    }

    public var values: Values {
        .init(
            eTag: eTag,
            xLimitDefaultCertsPerContractLimit: xLimitDefaultCertsPerContractLimit,
            xLimitDefaultCertsPerContractRemaining: xLimitDefaultCertsPerContractRemaining,
            xLimitHostsPerPropertyLimit: xLimitHostsPerPropertyLimit,
            xLimitHostsPerPropertyRemaining: xLimitHostsPerPropertyRemaining
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Limit-Default-Certs-Per-Contract-Limit")
        public var xLimitDefaultCertsPerContractLimit: String?
        @Named("X-Limit-Default-Certs-Per-Contract-Remaining")
        public var xLimitDefaultCertsPerContractRemaining: String?
        @Named("X-Limit-Hosts-Per-Property-Limit")
        public var xLimitHostsPerPropertyLimit: String?
        @Named("X-Limit-Hosts-Per-Property-Remaining")
        public var xLimitHostsPerPropertyRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitDefaultCertsPerContractLimit: String? = nil,
            xLimitDefaultCertsPerContractRemaining: String? = nil,
            xLimitHostsPerPropertyLimit: String? = nil,
            xLimitHostsPerPropertyRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitDefaultCertsPerContractLimit = xLimitDefaultCertsPerContractLimit
            self.xLimitDefaultCertsPerContractRemaining = xLimitDefaultCertsPerContractRemaining
            self.xLimitHostsPerPropertyLimit = xLimitHostsPerPropertyLimit
            self.xLimitHostsPerPropertyRemaining = xLimitHostsPerPropertyRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.UpdateHeaders {
    public static var names: [String] {
        ["ETag", "X-Limit-Default-Certs-Per-Contract-Limit", "X-Limit-Default-Certs-Per-Contract-Remaining", "X-Limit-Hosts-Per-Property-Limit", "X-Limit-Hosts-Per-Property-Remaining"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            eTag: values.eTag,
            xLimitDefaultCertsPerContractLimit: values.xLimitDefaultCertsPerContractLimit,
            xLimitDefaultCertsPerContractRemaining: values.xLimitDefaultCertsPerContractRemaining,
            xLimitHostsPerPropertyLimit: values.xLimitHostsPerPropertyLimit,
            xLimitHostsPerPropertyRemaining: values.xLimitHostsPerPropertyRemaining
        )
    }

    public var values: Values {
        .init(
            eTag: eTag,
            xLimitDefaultCertsPerContractLimit: xLimitDefaultCertsPerContractLimit,
            xLimitDefaultCertsPerContractRemaining: xLimitDefaultCertsPerContractRemaining,
            xLimitHostsPerPropertyLimit: xLimitHostsPerPropertyLimit,
            xLimitHostsPerPropertyRemaining: xLimitHostsPerPropertyRemaining
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Limit-Default-Certs-Per-Contract-Limit")
        public var xLimitDefaultCertsPerContractLimit: String?
        @Named("X-Limit-Default-Certs-Per-Contract-Remaining")
        public var xLimitDefaultCertsPerContractRemaining: String?
        @Named("X-Limit-Hosts-Per-Property-Limit")
        public var xLimitHostsPerPropertyLimit: String?
        @Named("X-Limit-Hosts-Per-Property-Remaining")
        public var xLimitHostsPerPropertyRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitDefaultCertsPerContractLimit: String? = nil,
            xLimitDefaultCertsPerContractRemaining: String? = nil,
            xLimitHostsPerPropertyLimit: String? = nil,
            xLimitHostsPerPropertyRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitDefaultCertsPerContractLimit = xLimitDefaultCertsPerContractLimit
            self.xLimitDefaultCertsPerContractRemaining = xLimitDefaultCertsPerContractRemaining
            self.xLimitHostsPerPropertyLimit = xLimitHostsPerPropertyLimit
            self.xLimitHostsPerPropertyRemaining = xLimitHostsPerPropertyRemaining
        }
    }
}
