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
    public struct Build: Build.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AkamaiPropertyManagerContracts.API.Build.Request.GetQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Build
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Build: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Build.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/build"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Build.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Build {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Build.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}
