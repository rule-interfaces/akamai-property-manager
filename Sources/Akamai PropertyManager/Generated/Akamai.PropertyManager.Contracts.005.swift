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
    public struct RulesSearchRequests: RulesSearchRequests.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.Create>
            func get(
                bulkSearchId: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkSearch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/bulk/rules-search-requests"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.Create.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/bulk/rules-search-requests"
        \.bulkSearchId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request {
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

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bulkSearchQuery")
        public var bulkSearchQuery: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.BulkSearchQuery
        @Named("propertyType")
        public var propertyType: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.PropertyType?

        public init(
            bulkSearchQuery: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.BulkSearchQuery,
            propertyType: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.PropertyType? = nil
        ) {
            self.bulkSearchQuery = bulkSearchQuery
            self.propertyType = propertyType
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request {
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

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bulkSearchLink")
        public var bulkSearchLink: String

        public init(bulkSearchLink: String) {
            self.bulkSearchLink = bulkSearchLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.BulkSearchQuery.Syntax {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.BulkSearchQuery {
    public enum Syntax: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonpath = "JSONPATH"
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.PropertyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRADITIONAL": .traditional
            case "HOSTNAME_BUCKET": .hostnameBucket
            case "INCLUDE": .include
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .traditional: "TRADITIONAL"
        case .hostnameBucket: "HOSTNAME_BUCKET"
        case .include: "INCLUDE"
        case .other(let value): value
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSearchQuery: Hashable, Sendable, JSON.Coded {
        public var match: String
        public let syntax: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.BulkSearchQuery.Syntax
        @Named("bulkSearchQualifiers")
        public var bulkSearchQualifiers: [String]?

        public init(match: String, bulkSearchQualifiers: [String]? = nil) {
            self.match = match
            self.bulkSearchQualifiers = bulkSearchQualifiers
            self.syntax = .jsonpath
        }

        private init(match: String, syntax: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create.BulkSearchQuery.Syntax, bulkSearchQualifiers: [String]?) {
            self.match = match
            self.syntax = syntax
            self.bulkSearchQualifiers = bulkSearchQualifiers
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Request.Create {
    public enum PropertyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case traditional
        case hostnameBucket
        case include
        case other(String)
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
