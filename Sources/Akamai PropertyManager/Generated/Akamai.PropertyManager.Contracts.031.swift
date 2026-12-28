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
    public struct Activations: Activations.Interface, Sendable {
        public protocol Interface {
            func list(
                propertyId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyActivations
            func create(
                propertyId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.Create>
            func get(
                propertyId: String,
                activationId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.GetHeaders, Akamai.PropertyManager.PropertyActivations>
            func delete(
                propertyId: String,
                activationId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.DeleteQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.PropertyActivations
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "activations"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Activations.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/properties"
        \.propertyId
        "activations"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Activations.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.Create.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "activations"
        \.activationId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Activations.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.GetHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.PropertyActivations.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.GetHeaders.self), HTTP.Reply.JSON(Akamai.PropertyManager.PropertyActivations.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "papi/v1/properties"
        \.propertyId
        "activations"
        \.activationId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Activations.Request.DeleteQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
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

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create.Network
        @Named("notifyEmails")
        public var notifyEmails: [String]
        @Named("propertyVersion")
        public var propertyVersion: Int64
        @Named("acknowledgeAllWarnings")
        public var acknowledgeAllWarnings: Bool?
        @Named("acknowledgeWarnings")
        public var acknowledgeWarnings: [String]?
        @Named("activationType")
        public var activationType: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create.ActivationType?
        @Named("delayValidations")
        public var delayValidations: Bool?
        @Named("fastPush")
        public var fastPush: Bool?
        @Named("ignoreHttpErrors")
        public var ignoreHttpErrors: Bool?
        public var note: String?
        @Named("useFastFallback")
        public var useFastFallback: Bool?
        @Named("complianceRecord")
        public var complianceRecord: Akamai.PropertyManager.ComplianceRecord?

        public init(
            network: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create.Network,
            notifyEmails: [String],
            propertyVersion: Int64,
            acknowledgeAllWarnings: Bool? = nil,
            acknowledgeWarnings: [String]? = nil,
            activationType: AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create.ActivationType? = nil,
            delayValidations: Bool? = nil,
            fastPush: Bool? = nil,
            ignoreHttpErrors: Bool? = nil,
            note: String? = nil,
            useFastFallback: Bool? = nil,
            complianceRecord: Akamai.PropertyManager.ComplianceRecord? = nil
        ) {
            self.network = network
            self.notifyEmails = notifyEmails
            self.propertyVersion = propertyVersion
            self.acknowledgeAllWarnings = acknowledgeAllWarnings
            self.acknowledgeWarnings = acknowledgeWarnings
            self.activationType = activationType
            self.delayValidations = delayValidations
            self.fastPush = fastPush
            self.ignoreHttpErrors = ignoreHttpErrors
            self.note = note
            self.useFastFallback = useFastFallback
            self.complianceRecord = complianceRecord
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Request {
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

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Request {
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

extension AkamaiPropertyManagerContracts.API.Properties.Activations {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("activationLink")
        public var activationLink: String

        public init(activationLink: String) {
            self.activationLink = activationLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var retryAfter: String?

        public init(retryAfter: String? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create.ActivationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVATE": .activate
            case "DEACTIVATE": .deactivate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activate: "ACTIVATE"
        case .deactivate: "DEACTIVATE"
        case .other(let value): value
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create.Network {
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

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create {
    public enum ActivationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activate
        case deactivate
        case other(String)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Request.Create {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.GetHeaders {
    public static var names: [String] { ["Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter)
    }

    public var values: Values { .init(retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Activations.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Retry-After")
        public var retryAfter: String?

        public init(retryAfter: String? = nil) {
            self.retryAfter = retryAfter
        }
    }
}
