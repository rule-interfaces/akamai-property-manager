import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Products: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("contractId")
        public var contractId: String?
        public var products: Akamai.PropertyManager.Products.ProductsValue?

        public init(accountId: String? = nil, contractId: String? = nil, products: Akamai.PropertyManager.Products.ProductsValue? = nil) {
            self.accountId = accountId
            self.contractId = contractId
            self.products = products
        }
    }
}

extension Akamai.PropertyManager.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductsValue: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.Product]?

        public init(items: [Akamai.PropertyManager.Product]? = nil) {
            self.items = items
        }
    }
}
