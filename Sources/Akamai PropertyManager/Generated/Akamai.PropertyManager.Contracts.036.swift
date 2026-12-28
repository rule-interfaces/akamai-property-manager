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

extension AkamaiPropertyManagerContracts.API.Properties.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AvailableBehaviors: AvailableBehaviors.Interface, Sendable {
        public protocol Interface {
            func list(
                propertyId: String,
                propertyVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.AvailableBehaviors
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "versions"
        \.propertyVersion
        "available-behaviors"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}
