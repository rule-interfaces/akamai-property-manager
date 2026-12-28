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

extension AkamaiPropertyManagerContracts.API.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FindByValue: FindByValue.Interface, Sendable {
        public protocol Interface {
            func find(
                _ query: AkamaiPropertyManagerContracts.API.Search.FindByValue.Request.FindQuery,
                _ request: AkamaiPropertyManagerContracts.API.Search.FindByValue.Request.Find
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.SearchResults
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Search.FindByValue: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Search.FindByValue.Find: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/search/find-by-value"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Search.FindByValue.Request.FindQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Search.FindByValue.Request.Find.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Search.FindByValue {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Search.FindByValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FindQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Search.FindByValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Find: Hashable, Sendable, JSON.Coded {
        @Named("edgeHostname")
        public var edgeHostname: String?
        public var hostname: String?
        @Named("includeName")
        public var includeName: String?
        @Named("propertyName")
        public var propertyName: String?

        public init(edgeHostname: String? = nil, hostname: String? = nil, includeName: String? = nil, propertyName: String? = nil) {
            self.edgeHostname = edgeHostname
            self.hostname = hostname
            self.includeName = includeName
            self.propertyName = propertyName
        }
    }
}
