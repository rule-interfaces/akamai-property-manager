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

extension AkamaiPropertyManagerContracts.API.Hostnames {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditHistory: AuditHistory.Interface, Sendable {
        public protocol Interface {
            func list(
                hostname: String,
                _ query: AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameHistory
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/hostnames"
        \.hostname
        "audit-history"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}
