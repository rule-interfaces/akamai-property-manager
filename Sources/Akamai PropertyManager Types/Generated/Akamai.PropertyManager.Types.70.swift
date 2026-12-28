import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String
        @Named("productName")
        public var productName: String

        public init(productId: String, productName: String) {
            self.productId = productId
            self.productName = productName
        }
    }
}
