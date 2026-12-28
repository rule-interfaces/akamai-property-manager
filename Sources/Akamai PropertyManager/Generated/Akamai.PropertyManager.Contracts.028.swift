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
    public struct Includes: Includes.Interface, Sendable {
        public protocol Interface {
            var validationResults: AkamaiPropertyManagerContracts.API.Includes.ValidationResults { get }
            var activations: AkamaiPropertyManagerContracts.API.Includes.Activations { get }
            var parents: AkamaiPropertyManagerContracts.API.Includes.Parents { get }
            var versions: AkamaiPropertyManagerContracts.API.Includes.Versions { get }
            func list(_ query: AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Includes
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Includes.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Includes.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Includes.Reply.Create>
            func get(includeId: String, _ query: AkamaiPropertyManagerContracts.API.Includes.Request.GetQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Includes
            func delete(
                includeId: String,
                _ query: AkamaiPropertyManagerContracts.API.Includes.Request.DeleteQuery
            ) async throws(Akamai.PropertyManager.Failure) -> AkamaiPropertyManagerContracts.API.Includes.Reply.Delete
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Includes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/includes"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/includes"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Includes.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Includes.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Includes.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Includes.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Includes.Reply.CreateHeaders.self), HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Includes.Reply.Create.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/includes"
        \.includeId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Includes.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "papi/v1/includes"
        \.includeId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Includes.Request.DeleteQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Includes {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Includes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        @Named("modifiedSince")
        public var modifiedSince: String?
        @Named("modifiedNetwork")
        public var modifiedNetwork: AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery.ModifiedNetwork?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(
            contractId: String,
            groupId: String,
            modifiedSince: String? = nil,
            modifiedNetwork: AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery.ModifiedNetwork? = nil,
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

extension AkamaiPropertyManagerContracts.API.Includes.Request {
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

extension AkamaiPropertyManagerContracts.API.Includes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("includeName")
        public var includeName: String
        @Named("includeType")
        public var includeType: AkamaiPropertyManagerContracts.API.Includes.Request.Create.IncludeType
        @Named("productId")
        public var productId: String
        @Named("cloneFrom")
        public var cloneFrom: AkamaiPropertyManagerContracts.API.Includes.Request.Create.CloneFrom?
        @Named("ruleFormat")
        public var ruleFormat: String?

        public init(
            includeName: String,
            includeType: AkamaiPropertyManagerContracts.API.Includes.Request.Create.IncludeType,
            productId: String,
            cloneFrom: AkamaiPropertyManagerContracts.API.Includes.Request.Create.CloneFrom? = nil,
            ruleFormat: String? = nil
        ) {
            self.includeName = includeName
            self.includeType = includeType
            self.productId = productId
            self.cloneFrom = cloneFrom
            self.ruleFormat = ruleFormat
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Request {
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

extension AkamaiPropertyManagerContracts.API.Includes.Request {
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

extension AkamaiPropertyManagerContracts.API.Includes {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Includes.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?
        public var xLimitIncludesPerContractLimit: String?
        public var xLimitIncludesPerContractRemaining: String?

        public init(location: String? = nil, xLimitIncludesPerContractLimit: String? = nil, xLimitIncludesPerContractRemaining: String? = nil) {
            self.location = location
            self.xLimitIncludesPerContractLimit = xLimitIncludesPerContractLimit
            self.xLimitIncludesPerContractRemaining = xLimitIncludesPerContractRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("includeLink")
        public var includeLink: String

        public init(includeLink: String) {
            self.includeLink = includeLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery.ModifiedNetwork {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Includes.Request.ListQuery {
    public enum ModifiedNetwork: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case production = "PRODUCTION"
        case staging = "STAGING"
        case both = "BOTH"
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Request.Create.IncludeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMON_SETTINGS": .commonSettings
            case "MICROSERVICES": .microservices
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commonSettings: "COMMON_SETTINGS"
        case .microservices: "MICROSERVICES"
        case .other(let value): value
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloneFrom: Hashable, Sendable, JSON.Coded {
        @Named("includeId")
        public var includeId: String
        public var version: Int64
        @Named("cloneFromVersionEtag")
        public var cloneFromVersionEtag: String?

        public init(includeId: String, version: Int64, cloneFromVersionEtag: String? = nil) {
            self.includeId = includeId
            self.version = version
            self.cloneFromVersionEtag = cloneFromVersionEtag
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Request.Create {
    public enum IncludeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commonSettings
        case microservices
        case other(String)
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Reply.CreateHeaders {
    public static var names: [String] { ["Location", "X-Limit-Includes-Per-Contract-Limit", "X-Limit-Includes-Per-Contract-Remaining"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, xLimitIncludesPerContractLimit: values.xLimitIncludesPerContractLimit, xLimitIncludesPerContractRemaining: values.xLimitIncludesPerContractRemaining)
    }

    public var values: Values { .init(location: location, xLimitIncludesPerContractLimit: xLimitIncludesPerContractLimit, xLimitIncludesPerContractRemaining: xLimitIncludesPerContractRemaining) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Includes.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?
        @Named("X-Limit-Includes-Per-Contract-Limit")
        public var xLimitIncludesPerContractLimit: String?
        @Named("X-Limit-Includes-Per-Contract-Remaining")
        public var xLimitIncludesPerContractRemaining: String?

        public init(location: String? = nil, xLimitIncludesPerContractLimit: String? = nil, xLimitIncludesPerContractRemaining: String? = nil) {
            self.location = location
            self.xLimitIncludesPerContractLimit = xLimitIncludesPerContractLimit
            self.xLimitIncludesPerContractRemaining = xLimitIncludesPerContractRemaining
        }
    }
}
