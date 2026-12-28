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

extension AkamaiPropertyManagerContracts.API.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MappingUseCases: MappingUseCases.Interface, Sendable {
        public protocol Interface {
            func list(
                productId: String,
                _ query: AkamaiPropertyManagerContracts.API.Products.MappingUseCases.Request.ListQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.ProductUseCases
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Products.MappingUseCases: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Products.MappingUseCases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/products"
        \.productId
        "mapping-use-cases"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Products.MappingUseCases.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Products.MappingUseCases {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Products.MappingUseCases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}
