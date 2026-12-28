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
    public struct PropertyVersionCreations: PropertyVersionCreations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<
                    AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.CreateHeaders,
                    AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.Create
                >
            func get(
                bulkCreateId: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkVersionCreation
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/bulk/property-version-creations"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.Create.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/bulk/property-version-creations"
        \.bulkCreateId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request {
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

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createPropertyVersions")
        public var createPropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.Create.CreatePropertyVersions]

        public init(createPropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.Create.CreatePropertyVersions]) {
            self.createPropertyVersions = createPropertyVersions
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request {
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

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bulkCreateVersionLink")
        public var bulkCreateVersionLink: String

        public init(bulkCreateVersionLink: String) {
            self.bulkCreateVersionLink = bulkCreateVersionLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePropertyVersions: Hashable, Sendable, JSON.Coded {
        @Named("createFromVersion")
        public var createFromVersion: Int64
        @Named("propertyId")
        public var propertyId: String
        @Named("createFromVersionEtag")
        public var createFromVersionEtag: String?

        public init(createFromVersion: Int64, propertyId: String, createFromVersionEtag: String? = nil) {
            self.createFromVersion = createFromVersion
            self.propertyId = propertyId
            self.createFromVersionEtag = createFromVersionEtag
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
