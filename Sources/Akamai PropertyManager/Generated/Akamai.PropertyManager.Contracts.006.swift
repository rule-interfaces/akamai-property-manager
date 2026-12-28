public import Akamai_PropertyManager_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AkamaiPropertyManagerContracts.API.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RulesSearchRequestsSynch: RulesSearchRequestsSynch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkSearch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/bulk/rules-search-requests-synch"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request {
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

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bulkSearchQuery")
        public var bulkSearchQuery: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.BulkSearchQuery
        @Named("propertyType")
        public var propertyType: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.PropertyType?

        public init(
            bulkSearchQuery: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.BulkSearchQuery,
            propertyType: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.PropertyType? = nil
        ) {
            self.bulkSearchQuery = bulkSearchQuery
            self.propertyType = propertyType
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.BulkSearchQuery.Syntax {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.BulkSearchQuery {
    public enum Syntax: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonpath = "JSONPATH"
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.PropertyType {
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

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSearchQuery: Hashable, Sendable, JSON.Coded {
        public var match: String
        public let syntax: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.BulkSearchQuery.Syntax
        @Named("bulkSearchQualifiers")
        public var bulkSearchQualifiers: [String]?

        public init(match: String, bulkSearchQualifiers: [String]? = nil) {
            self.match = match
            self.bulkSearchQualifiers = bulkSearchQualifiers
            self.syntax = .jsonpath
        }

        private init(match: String, syntax: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create.BulkSearchQuery.Syntax, bulkSearchQualifiers: [String]?) {
            self.match = match
            self.syntax = syntax
            self.bulkSearchQualifiers = bulkSearchQualifiers
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Request.Create {
    public enum PropertyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case traditional
        case hostnameBucket
        case include
        case other(String)
    }
}
