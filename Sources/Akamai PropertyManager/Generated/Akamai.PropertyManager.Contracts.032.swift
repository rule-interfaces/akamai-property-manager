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
import JSON

extension AkamaiPropertyManagerContracts.API.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostnameActivations: HostnameActivations.Interface, Sendable {
        public protocol Interface {
            func list(
                propertyId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameActivations
            func get(
                propertyId: String,
                hostnameActivationId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Reply.GetHeaders, Akamai.PropertyManager.HostnameActivations>
            func delete(
                propertyId: String,
                hostnameActivationId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.DeleteQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameActivations
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "hostname-activations"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "hostname-activations"
        \.hostnameActivationId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Reply.GetHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.HostnameActivations.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Akamai.PropertyManager.HostnameActivations.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "papi/v1/properties"
        \.propertyId
        "hostname-activations"
        \.hostnameActivationId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request.DeleteQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(offset: Int64? = nil, limit: Int64? = nil, contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) {
            self.offset = offset
            self.limit = limit
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        @Named("includeHostnames")
        public var includeHostnames: Bool?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String, groupId: String, includeHostnames: Bool? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.includeHostnames = includeHostnames
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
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

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var retryAfter: String?

        public init(retryAfter: String? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Reply.GetHeaders {
    public static var names: [String] { ["Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter)
    }

    public var values: Values { .init(retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Retry-After")
        public var retryAfter: String?

        public init(retryAfter: String? = nil) {
            self.retryAfter = retryAfter
        }
    }
}
