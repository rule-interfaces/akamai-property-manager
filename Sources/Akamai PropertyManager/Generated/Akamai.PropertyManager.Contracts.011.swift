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
    public struct CustomBehaviors: CustomBehaviors.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AkamaiPropertyManagerContracts.API.CustomBehaviors.Request.ListQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CustomBehaviors
            func get(
                behaviorId: String,
                _ query: AkamaiPropertyManagerContracts.API.CustomBehaviors.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CustomBehaviors
        }
    }
}

extension AkamaiPropertyManagerContracts.API.CustomBehaviors: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.CustomBehaviors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/custom-behaviors"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.CustomBehaviors.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.CustomBehaviors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/custom-behaviors"
        \.behaviorId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.CustomBehaviors.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.CustomBehaviors {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.CustomBehaviors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.CustomBehaviors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}
