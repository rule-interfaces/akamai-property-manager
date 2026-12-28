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
    public struct CustomOverrides: CustomOverrides.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AkamaiPropertyManagerContracts.API.CustomOverrides.Request.ListQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CustomOverrides
            func get(
                overrideId: String,
                _ query: AkamaiPropertyManagerContracts.API.CustomOverrides.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CustomOverrides
        }
    }
}

extension AkamaiPropertyManagerContracts.API.CustomOverrides: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.CustomOverrides.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/custom-overrides"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.CustomOverrides.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.CustomOverrides.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/custom-overrides"
        \.overrideId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.CustomOverrides.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.CustomOverrides {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.CustomOverrides.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.CustomOverrides.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}
