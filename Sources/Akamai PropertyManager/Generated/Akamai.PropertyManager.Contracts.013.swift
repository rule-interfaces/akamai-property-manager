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

extension AkamaiPropertyManagerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edgehostnames: Edgehostnames.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.ListHeaders, Akamai.PropertyManager.EdgeHostnames>
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.Create>
            func get(
                edgeHostnameId: String,
                _ query: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.EdgeHostnames
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/edgehostnames"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Edgehostnames.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.ListHeaders>, HTTP.Reply.JSON<Akamai.PropertyManager.EdgeHostnames.Codec>>,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.ListHeaders.self), HTTP.Reply.JSON(Akamai.PropertyManager.EdgeHostnames.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/edgehostnames"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Edgehostnames.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.Create.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/edgehostnames"
        \.edgeHostnameId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Edgehostnames.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        public var options: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String, groupId: String, options: String? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.options = options
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        public var options: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String, groupId: String, options: String? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.options = options
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("domainPrefix")
        public var domainPrefix: String
        @Named("domainSuffix")
        public var domainSuffix: String
        @Named("ipVersionBehavior")
        public var ipVersionBehavior: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.IpVersionBehavior
        @Named("productId")
        public var productId: String
        @Named("certEnrollmentId")
        public var certEnrollmentId: Int64?
        public var secure: Bool?
        @Named("secureNetwork")
        public var secureNetwork: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.SecureNetwork?
        @Named("slotNumber")
        public var slotNumber: Int64?
        @Named("useCases")
        public var useCases: [Akamai.PropertyManager.UseCase]?
        @Named("httpsServiceBinding")
        public var httpsServiceBinding: String?

        public init(
            domainPrefix: String,
            domainSuffix: String,
            ipVersionBehavior: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.IpVersionBehavior,
            productId: String,
            certEnrollmentId: Int64? = nil,
            secure: Bool? = nil,
            secureNetwork: AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.SecureNetwork? = nil,
            slotNumber: Int64? = nil,
            useCases: [Akamai.PropertyManager.UseCase]? = nil,
            httpsServiceBinding: String? = nil
        ) {
            self.domainPrefix = domainPrefix
            self.domainSuffix = domainSuffix
            self.ipVersionBehavior = ipVersionBehavior
            self.productId = productId
            self.certEnrollmentId = certEnrollmentId
            self.secure = secure
            self.secureNetwork = secureNetwork
            self.slotNumber = slotNumber
            self.useCases = useCases
            self.httpsServiceBinding = httpsServiceBinding
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        public var options: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String, groupId: String, options: String? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.options = options
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xLimitEdgehostnamesPerContractLimit: String?
        public var xLimitEdgehostnamesPerContractRemaining: String?

        public init(xLimitEdgehostnamesPerContractLimit: String? = nil, xLimitEdgehostnamesPerContractRemaining: String? = nil) {
            self.xLimitEdgehostnamesPerContractLimit = xLimitEdgehostnamesPerContractLimit
            self.xLimitEdgehostnamesPerContractRemaining = xLimitEdgehostnamesPerContractRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?
        public var xLimitEdgehostnamesPerContractLimit: String?
        public var xLimitEdgehostnamesPerContractRemaining: String?

        public init(location: String? = nil, xLimitEdgehostnamesPerContractLimit: String? = nil, xLimitEdgehostnamesPerContractRemaining: String? = nil) {
            self.location = location
            self.xLimitEdgehostnamesPerContractLimit = xLimitEdgehostnamesPerContractLimit
            self.xLimitEdgehostnamesPerContractRemaining = xLimitEdgehostnamesPerContractRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("edgeHostnameLink")
        public var edgeHostnameLink: String

        public init(edgeHostnameLink: String) {
            self.edgeHostnameLink = edgeHostnameLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.ListHeaders {
    public static var names: [String] { ["X-Limit-Edgehostnames-Per-Contract-Limit", "X-Limit-Edgehostnames-Per-Contract-Remaining"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xLimitEdgehostnamesPerContractLimit: values.xLimitEdgehostnamesPerContractLimit, xLimitEdgehostnamesPerContractRemaining: values.xLimitEdgehostnamesPerContractRemaining)
    }

    public var values: Values { .init(xLimitEdgehostnamesPerContractLimit: xLimitEdgehostnamesPerContractLimit, xLimitEdgehostnamesPerContractRemaining: xLimitEdgehostnamesPerContractRemaining) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Limit-Edgehostnames-Per-Contract-Limit")
        public var xLimitEdgehostnamesPerContractLimit: String?
        @Named("X-Limit-Edgehostnames-Per-Contract-Remaining")
        public var xLimitEdgehostnamesPerContractRemaining: String?

        public init(xLimitEdgehostnamesPerContractLimit: String? = nil, xLimitEdgehostnamesPerContractRemaining: String? = nil) {
            self.xLimitEdgehostnamesPerContractLimit = xLimitEdgehostnamesPerContractLimit
            self.xLimitEdgehostnamesPerContractRemaining = xLimitEdgehostnamesPerContractRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.IpVersionBehavior {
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

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create.SecureNetwork {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENHANCED_TLS": .enhancedTls
            case "STANDARD_TLS": .standardTls
            case "SHARED_CERT": .sharedCert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enhancedTls: "ENHANCED_TLS"
        case .standardTls: "STANDARD_TLS"
        case .sharedCert: "SHARED_CERT"
        case .other(let value): value
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create {
    public enum IpVersionBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipv4
        case ipv6Compliance
        case other(String)
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Request.Create {
    public enum SecureNetwork: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enhancedTls
        case standardTls
        case sharedCert
        case other(String)
    }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.CreateHeaders {
    public static var names: [String] { ["Location", "X-Limit-Edgehostnames-Per-Contract-Limit", "X-Limit-Edgehostnames-Per-Contract-Remaining"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            location: values.location,
            xLimitEdgehostnamesPerContractLimit: values.xLimitEdgehostnamesPerContractLimit,
            xLimitEdgehostnamesPerContractRemaining: values.xLimitEdgehostnamesPerContractRemaining
        )
    }

    public var values: Values {
        .init(location: location, xLimitEdgehostnamesPerContractLimit: xLimitEdgehostnamesPerContractLimit, xLimitEdgehostnamesPerContractRemaining: xLimitEdgehostnamesPerContractRemaining)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Edgehostnames.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?
        @Named("X-Limit-Edgehostnames-Per-Contract-Limit")
        public var xLimitEdgehostnamesPerContractLimit: String?
        @Named("X-Limit-Edgehostnames-Per-Contract-Remaining")
        public var xLimitEdgehostnamesPerContractRemaining: String?

        public init(location: String? = nil, xLimitEdgehostnamesPerContractLimit: String? = nil, xLimitEdgehostnamesPerContractRemaining: String? = nil) {
            self.location = location
            self.xLimitEdgehostnamesPerContractLimit = xLimitEdgehostnamesPerContractLimit
            self.xLimitEdgehostnamesPerContractRemaining = xLimitEdgehostnamesPerContractRemaining
        }
    }
}
