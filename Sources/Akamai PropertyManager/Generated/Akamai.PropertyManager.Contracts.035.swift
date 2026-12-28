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

extension AkamaiPropertyManagerContracts.API.Properties.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get(
                propertyId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Reply.GetHeaders, Akamai.PropertyManager.PropertyVersions?>
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "versions/latest"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Reply.GetHeaders>,
                HTTP.Reply.Followed<HTTP.Reply.JSON<Akamai.PropertyManager.PropertyVersions.Codec>>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Reply.GetHeaders.self),
                HTTP.Reply.Followed(HTTP.Reply.JSON(Akamai.PropertyManager.PropertyVersions.coder)),
                redirects: true
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("activatedOn")
        public var activatedOn: AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery.ActivatedOn?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(
            activatedOn: AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery.ActivatedOn? = nil,
            contractId: String? = nil,
            groupId: String? = nil,
            accountSwitchKey: String? = nil
        ) {
            self.activatedOn = activatedOn
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery.ActivatedOn {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Request.GetQuery {
    public enum ActivatedOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case staging = "STAGING"
        case production = "PRODUCTION"
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
