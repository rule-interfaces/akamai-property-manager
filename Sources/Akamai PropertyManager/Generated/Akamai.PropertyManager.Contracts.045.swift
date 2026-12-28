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

extension AkamaiPropertyManagerContracts.API.Schemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            func get(filename: String, _ query: AkamaiPropertyManagerContracts.API.Schemas.Request.Request.GetQuery) async throws(Akamai.PropertyManager.Failure) -> JSON
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Schemas.Request: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Schemas.Request.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/schemas/request"
        \.filename
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Schemas.Request.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Schemas.Request {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Schemas.Request.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}
