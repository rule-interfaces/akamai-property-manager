import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableCriterion: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("schemaLink")
        public var schemaLink: String

        public init(name: String, schemaLink: String) {
            self.name = name
            self.schemaLink = schemaLink
        }
    }
}
