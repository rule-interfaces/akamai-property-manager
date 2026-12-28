import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UseCase: Hashable, Sendable, JSON.Coded {
        public var option: String
        public let type: Akamai.PropertyManager.UseCase.TypeValue
        @Named("useCase")
        public var useCase: String

        public init(option: String, useCase: String) {
            self.option = option
            self.useCase = useCase
            self.type = .global
        }

        private init(option: String, type: Akamai.PropertyManager.UseCase.TypeValue, useCase: String) {
            self.option = option
            self.type = type
            self.useCase = useCase
        }
    }
}

extension Akamai.PropertyManager.UseCase.TypeValue {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.UseCase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}
