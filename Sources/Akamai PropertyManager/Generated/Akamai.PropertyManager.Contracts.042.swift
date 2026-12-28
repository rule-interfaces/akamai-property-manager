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
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var activations: AkamaiPropertyManagerContracts.API.Properties.Activations { get }
            var hostnameActivations: AkamaiPropertyManagerContracts.API.Properties.HostnameActivations { get }
            var hostnames: AkamaiPropertyManagerContracts.API.Properties.Hostnames { get }
            var versions: AkamaiPropertyManagerContracts.API.Properties.Versions { get }
            func list(
                _ query: AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Reply.ListHeaders, Akamai.PropertyManager.Properties>
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Properties.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Properties.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Properties.Reply.Create>
            func get(propertyId: String, _ query: AkamaiPropertyManagerContracts.API.Properties.Request.GetQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Properties
            func delete(
                propertyId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Request.DeleteQuery
            ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Properties.Reply.Delete
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Properties.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Reply.ListHeaders>, HTTP.Reply.JSON<Akamai.PropertyManager.Properties.Codec>>,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Reply.ListHeaders.self), HTTP.Reply.JSON(Akamai.PropertyManager.Properties.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/properties"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Properties.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Properties.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Properties.Reply.Create.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "papi/v1/properties"
        \.propertyId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Request.DeleteQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        @Named("modifiedSince")
        public var modifiedSince: String?
        @Named("modifiedNetwork")
        public var modifiedNetwork: AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery.ModifiedNetwork?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(
            contractId: String,
            groupId: String,
            modifiedSince: String? = nil,
            modifiedNetwork: AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery.ModifiedNetwork? = nil,
            accountSwitchKey: String? = nil
        ) {
            self.contractId = contractId
            self.groupId = groupId
            self.modifiedSince = modifiedSince
            self.modifiedNetwork = modifiedNetwork
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String, groupId: String, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String
        @Named("propertyName")
        public var propertyName: String
        @Named("cloneFrom")
        public var cloneFrom: AkamaiPropertyManagerContracts.API.Properties.Request.Create.CloneFrom?
        @Named("ruleFormat")
        public var ruleFormat: String?
        @Named("useHostnameBucket")
        public var useHostnameBucket: Bool?

        public init(
            productId: String,
            propertyName: String,
            cloneFrom: AkamaiPropertyManagerContracts.API.Properties.Request.Create.CloneFrom? = nil,
            ruleFormat: String? = nil,
            useHostnameBucket: Bool? = nil
        ) {
            self.productId = productId
            self.propertyName = propertyName
            self.cloneFrom = cloneFrom
            self.ruleFormat = ruleFormat
            self.useHostnameBucket = useHostnameBucket
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension AkamaiPropertyManagerContracts.API.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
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

extension AkamaiPropertyManagerContracts.API.Properties {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xLimitPropertiesPerContractLimit: String?
        public var xLimitPropertiesPerContractRemaining: String?

        public init(xLimitPropertiesPerContractLimit: String? = nil, xLimitPropertiesPerContractRemaining: String? = nil) {
            self.xLimitPropertiesPerContractLimit = xLimitPropertiesPerContractLimit
            self.xLimitPropertiesPerContractRemaining = xLimitPropertiesPerContractRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?
        public var xLimitPropertiesPerContractLimit: String?
        public var xLimitPropertiesPerContractRemaining: String?

        public init(location: String? = nil, xLimitPropertiesPerContractLimit: String? = nil, xLimitPropertiesPerContractRemaining: String? = nil) {
            self.location = location
            self.xLimitPropertiesPerContractLimit = xLimitPropertiesPerContractLimit
            self.xLimitPropertiesPerContractRemaining = xLimitPropertiesPerContractRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("propertyLink")
        public var propertyLink: String

        public init(propertyLink: String) {
            self.propertyLink = propertyLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery.ModifiedNetwork {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Properties.Request.ListQuery {
    public enum ModifiedNetwork: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case production = "PRODUCTION"
        case staging = "STAGING"
        case both = "BOTH"
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Reply.ListHeaders {
    public static var names: [String] { ["X-Limit-Properties-Per-Contract-Limit", "X-Limit-Properties-Per-Contract-Remaining"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xLimitPropertiesPerContractLimit: values.xLimitPropertiesPerContractLimit, xLimitPropertiesPerContractRemaining: values.xLimitPropertiesPerContractRemaining)
    }

    public var values: Values { .init(xLimitPropertiesPerContractLimit: xLimitPropertiesPerContractLimit, xLimitPropertiesPerContractRemaining: xLimitPropertiesPerContractRemaining) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Limit-Properties-Per-Contract-Limit")
        public var xLimitPropertiesPerContractLimit: String?
        @Named("X-Limit-Properties-Per-Contract-Remaining")
        public var xLimitPropertiesPerContractRemaining: String?

        public init(xLimitPropertiesPerContractLimit: String? = nil, xLimitPropertiesPerContractRemaining: String? = nil) {
            self.xLimitPropertiesPerContractLimit = xLimitPropertiesPerContractLimit
            self.xLimitPropertiesPerContractRemaining = xLimitPropertiesPerContractRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloneFrom: Hashable, Sendable, JSON.Coded {
        @Named("propertyId")
        public var propertyId: String
        public var version: Int64
        @Named("cloneFromVersionEtag")
        public var cloneFromVersionEtag: String?
        @Named("copyHostnames")
        public var copyHostnames: Bool?

        public init(propertyId: String, version: Int64, cloneFromVersionEtag: String? = nil, copyHostnames: Bool? = nil) {
            self.propertyId = propertyId
            self.version = version
            self.cloneFromVersionEtag = cloneFromVersionEtag
            self.copyHostnames = copyHostnames
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Reply.CreateHeaders {
    public static var names: [String] { ["Location", "X-Limit-Properties-Per-Contract-Limit", "X-Limit-Properties-Per-Contract-Remaining"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            location: values.location,
            xLimitPropertiesPerContractLimit: values.xLimitPropertiesPerContractLimit,
            xLimitPropertiesPerContractRemaining: values.xLimitPropertiesPerContractRemaining
        )
    }

    public var values: Values {
        .init(location: location, xLimitPropertiesPerContractLimit: xLimitPropertiesPerContractLimit, xLimitPropertiesPerContractRemaining: xLimitPropertiesPerContractRemaining)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?
        @Named("X-Limit-Properties-Per-Contract-Limit")
        public var xLimitPropertiesPerContractLimit: String?
        @Named("X-Limit-Properties-Per-Contract-Remaining")
        public var xLimitPropertiesPerContractRemaining: String?

        public init(location: String? = nil, xLimitPropertiesPerContractLimit: String? = nil, xLimitPropertiesPerContractRemaining: String? = nil) {
            self.location = location
            self.xLimitPropertiesPerContractLimit = xLimitPropertiesPerContractLimit
            self.xLimitPropertiesPerContractRemaining = xLimitPropertiesPerContractRemaining
        }
    }
}
