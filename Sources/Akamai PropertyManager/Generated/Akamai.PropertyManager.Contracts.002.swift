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

extension AkamaiPropertyManagerContracts.API.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activations: Activations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.Create>
            func get(
                bulkActivationId: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkActivation
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/bulk/activations"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.Create.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/bulk/activations"
        \.bulkActivationId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Request {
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

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("activatePropertyVersions")
        public var activatePropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.ActivatePropertyVersions]
        @Named("defaultActivationSettings")
        public var defaultActivationSettings: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.DefaultActivationSettings?

        public init(
            activatePropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.ActivatePropertyVersions],
            defaultActivationSettings: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.DefaultActivationSettings? = nil
        ) {
            self.activatePropertyVersions = activatePropertyVersions
            self.defaultActivationSettings = defaultActivationSettings
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Request {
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

extension AkamaiPropertyManagerContracts.API.Bulk.Activations {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bulkActivationLink")
        public var bulkActivationLink: String

        public init(bulkActivationLink: String) {
            self.bulkActivationLink = bulkActivationLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.ActivatePropertyVersions.Network {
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

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.ActivatePropertyVersions {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivatePropertyVersions: Hashable, Sendable, JSON.Coded {
        public var network: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.ActivatePropertyVersions.Network
        @Named("propertyId")
        public var propertyId: String
        @Named("propertyVersion")
        public var propertyVersion: Int64
        @Named("acknowledgeWarnings")
        public var acknowledgeWarnings: [String]?
        public var note: String?
        @Named("acknowledgeAllWarnings")
        public var acknowledgeAllWarnings: Bool?
        @Named("notifyEmails")
        public var notifyEmails: [String]?

        public init(
            network: AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create.ActivatePropertyVersions.Network,
            propertyId: String,
            propertyVersion: Int64,
            acknowledgeWarnings: [String]? = nil,
            note: String? = nil,
            acknowledgeAllWarnings: Bool? = nil,
            notifyEmails: [String]? = nil
        ) {
            self.network = network
            self.propertyId = propertyId
            self.propertyVersion = propertyVersion
            self.acknowledgeWarnings = acknowledgeWarnings
            self.note = note
            self.acknowledgeAllWarnings = acknowledgeAllWarnings
            self.notifyEmails = notifyEmails
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultActivationSettings: Hashable, Sendable, JSON.Coded {
        @Named("acknowledgeAllWarnings")
        public var acknowledgeAllWarnings: Bool?
        @Named("fastPush")
        public var fastPush: Bool?
        @Named("notifyEmails")
        public var notifyEmails: [String]?
        @Named("useFastFallback")
        public var useFastFallback: Bool?

        public init(acknowledgeAllWarnings: Bool? = nil, fastPush: Bool? = nil, notifyEmails: [String]? = nil, useFastFallback: Bool? = nil) {
            self.acknowledgeAllWarnings = acknowledgeAllWarnings
            self.fastPush = fastPush
            self.notifyEmails = notifyEmails
            self.useFastFallback = useFastFallback
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Bulk.Activations.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
