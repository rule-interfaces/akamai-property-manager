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

extension AkamaiPropertyManagerContracts.API.Includes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var latest: AkamaiPropertyManagerContracts.API.Includes.Versions.Latest { get }
            var availableBehaviors: AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableBehaviors { get }
            var availableCriteria: AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableCriteria { get }
            var rules: AkamaiPropertyManagerContracts.API.Includes.Versions.Rules { get }
            func list(
                includeId: String,
                _ query: AkamaiPropertyManagerContracts.API.Includes.Versions.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeVersions
            func create(
                includeId: String,
                _ query: AkamaiPropertyManagerContracts.API.Includes.Versions.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Includes.Versions.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.Create>
            func get(
                includeId: String,
                includeVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Includes.Versions.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.GetHeaders, Akamai.PropertyManager.IncludeVersions>
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/includes"
        \.includeId
        "versions"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Includes.Versions.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/includes"
        \.includeId
        "versions"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Includes.Versions.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Includes.Versions.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.Create.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("papi/v1/includes/{}/versions/latest")
        "papi/v1/includes"
        \.includeId
        "versions"
        \.includeVersion
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Includes.Versions.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.IncludeVersions.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.GetHeaders.self), HTTP.Reply.JSON(Akamai.PropertyManager.IncludeVersions.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Request {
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

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Request {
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

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createFromVersion")
        public var createFromVersion: Int64
        @Named("createFromVersionEtag")
        public var createFromVersionEtag: String?

        public init(createFromVersion: Int64, createFromVersionEtag: String? = nil) {
            self.createFromVersion = createFromVersion
            self.createFromVersionEtag = createFromVersionEtag
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Request {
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

extension AkamaiPropertyManagerContracts.API.Includes.Versions {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("versionLink")
        public var versionLink: String

        public init(versionLink: String) {
            self.versionLink = versionLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Includes.Versions.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}
