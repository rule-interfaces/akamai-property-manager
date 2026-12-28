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

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Diff: Diff.Interface, Sendable {
        public protocol Interface {
            func list(
                propertyId: String,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameDifferences
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "hostnames/diff"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(offset: Int64? = nil, limit: Int64? = nil, contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) {
            self.offset = offset
            self.limit = limit
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}
