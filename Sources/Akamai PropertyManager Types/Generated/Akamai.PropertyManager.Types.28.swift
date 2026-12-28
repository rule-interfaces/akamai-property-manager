import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductUseCases: Hashable, Sendable, JSON.Coded {
        @Named("useCases")
        public var useCases: [Akamai.PropertyManager.ProductUseCases.UseCases]?

        public init(useCases: [Akamai.PropertyManager.ProductUseCases.UseCases]? = nil) {
            self.useCases = useCases
        }
    }
}

extension Akamai.PropertyManager.ProductUseCases.UseCases.TypeValue {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.ProductUseCases.UseCases {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}

extension Akamai.PropertyManager.ProductUseCases {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UseCases: Hashable, Sendable, JSON.Coded {
        public var options: [String]
        public let type: Akamai.PropertyManager.ProductUseCases.UseCases.TypeValue
        @Named("useCase")
        public var useCase: String

        public init(options: [String], useCase: String) {
            self.options = options
            self.useCase = useCase
            self.type = .global
        }

        private init(options: [String], type: Akamai.PropertyManager.ProductUseCases.UseCases.TypeValue, useCase: String) {
            self.options = options
            self.type = type
            self.useCase = useCase
        }
    }
}
