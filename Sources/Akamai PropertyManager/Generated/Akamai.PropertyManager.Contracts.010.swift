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
    public struct Cpcodes: Cpcodes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AkamaiPropertyManagerContracts.API.Cpcodes.Request.ListQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CPCodes
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Cpcodes.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Cpcodes.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Cpcodes.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Cpcodes.Reply.Create>
            func get(cpcodeId: String, _ query: AkamaiPropertyManagerContracts.API.Cpcodes.Request.GetQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CPCodes
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Cpcodes: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Cpcodes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/cpcodes"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Cpcodes.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Cpcodes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/cpcodes"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Cpcodes.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Cpcodes.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Cpcodes.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Cpcodes.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Cpcodes.Reply.CreateHeaders.self), HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Cpcodes.Reply.Create.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Cpcodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/cpcodes"
        \.cpcodeId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Cpcodes.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Cpcodes {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Cpcodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension AkamaiPropertyManagerContracts.API.Cpcodes.Request {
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

extension AkamaiPropertyManagerContracts.API.Cpcodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("cpcodeName")
        public var cpcodeName: String
        @Named("productId")
        public var productId: String

        public init(cpcodeName: String, productId: String) {
            self.cpcodeName = cpcodeName
            self.productId = productId
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Cpcodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension AkamaiPropertyManagerContracts.API.Cpcodes {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Cpcodes.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Cpcodes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("cpcodeLink")
        public var cpcodeLink: String

        public init(cpcodeLink: String) {
            self.cpcodeLink = cpcodeLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Cpcodes.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Cpcodes.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
