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

extension AkamaiPropertyManagerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSettings: ClientSettings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AkamaiPropertyManagerContracts.API.ClientSettings.Request.GetQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.ClientSettings
            func replace(
                _ query: AkamaiPropertyManagerContracts.API.ClientSettings.Request.ReplaceQuery,
                _ request: AkamaiPropertyManagerContracts.API.ClientSettings.Request.Replace
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.ClientSettings
        }
    }
}

extension AkamaiPropertyManagerContracts.API.ClientSettings: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.ClientSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/client-settings"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.ClientSettings.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.ClientSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "papi/v1/client-settings"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.ClientSettings.Request.ReplaceQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.ClientSettings.Request.Replace.self)
    }
}

extension AkamaiPropertyManagerContracts.API.ClientSettings {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.ClientSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.ClientSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.ClientSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("ruleFormat")
        public var ruleFormat: String
        @Named("usePrefixes")
        public var usePrefixes: Bool

        public init(ruleFormat: String, usePrefixes: Bool) {
            self.ruleFormat = ruleFormat
            self.usePrefixes = usePrefixes
        }
    }
}
