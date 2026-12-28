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
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var mappingUseCases: AkamaiPropertyManagerContracts.API.Products.MappingUseCases { get }
            func list(_ query: AkamaiPropertyManagerContracts.API.Products.Request.ListQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.Products
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Products: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Products.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/products"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Products.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Products {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Products.Request {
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
