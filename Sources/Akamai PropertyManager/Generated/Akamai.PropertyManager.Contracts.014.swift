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
import JSON

extension AkamaiPropertyManagerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AkamaiPropertyManagerContracts.API.Groups.Request.ListQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Groups
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Groups: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/groups"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Groups.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Groups {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}
