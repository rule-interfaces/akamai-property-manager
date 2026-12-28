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

extension AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func get(
                activationId: String,
                propertyId: String,
                propertyVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.IncludeValidation
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/includes/validation-results"
        \.activationId
        "properties"
        \.propertyId
        "versions"
        \.propertyVersion
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
