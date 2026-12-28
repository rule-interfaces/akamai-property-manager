import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleFeature: Hashable, Sendable, JSON.Coded {
        public var options: JSON
        public var name: String
        public var locked: Bool?
        public var uuid: String?
        @Named("templateUuid")
        public var templateUuid: String?

        public init(options: JSON, name: String, locked: Bool? = nil, uuid: String? = nil, templateUuid: String? = nil) {
            self.options = options
            self.name = name
            self.locked = locked
            self.uuid = uuid
            self.templateUuid = templateUuid
        }
    }
}
