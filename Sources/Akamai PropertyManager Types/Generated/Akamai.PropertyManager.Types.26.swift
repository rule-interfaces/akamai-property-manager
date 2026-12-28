import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var options: Akamai.PropertyManager.Rule.Options?
        @Named("advancedOverride")
        public var advancedOverride: String?
        public var behaviors: [Akamai.PropertyManager.RuleFeature]?
        public var children: [Akamai.PropertyManager.Rule]?
        public var criteria: [Akamai.PropertyManager.RuleFeature]?
        @Named("criteriaLocked")
        public var criteriaLocked: Bool?
        @Named("customOverride")
        public var customOverride: Akamai.PropertyManager.Rule.CustomOverride?
        public var uuid: String?
        public var variables: [Akamai.PropertyManager.RuleVariable]?
        public var comments: String?
        @Named("criteriaMustSatisfy")
        public var criteriaMustSatisfy: Akamai.PropertyManager.Rule.CriteriaMustSatisfy?
        @Named("templateUuid")
        public var templateUuid: String?
        @Named("templateLink")
        public var templateLink: String?

        public init(
            name: String,
            options: Akamai.PropertyManager.Rule.Options? = nil,
            advancedOverride: String? = nil,
            behaviors: [Akamai.PropertyManager.RuleFeature]? = nil,
            children: [Akamai.PropertyManager.Rule]? = nil,
            criteria: [Akamai.PropertyManager.RuleFeature]? = nil,
            criteriaLocked: Bool? = nil,
            customOverride: Akamai.PropertyManager.Rule.CustomOverride? = nil,
            uuid: String? = nil,
            variables: [Akamai.PropertyManager.RuleVariable]? = nil,
            comments: String? = nil,
            criteriaMustSatisfy: Akamai.PropertyManager.Rule.CriteriaMustSatisfy? = nil,
            templateUuid: String? = nil,
            templateLink: String? = nil
        ) {
            self.name = name
            self.options = options
            self.advancedOverride = advancedOverride
            self.behaviors = behaviors
            self.children = children
            self.criteria = criteria
            self.criteriaLocked = criteriaLocked
            self.customOverride = customOverride
            self.uuid = uuid
            self.variables = variables
            self.comments = comments
            self.criteriaMustSatisfy = criteriaMustSatisfy
            self.templateUuid = templateUuid
            self.templateLink = templateLink
        }
    }
}

extension Akamai.PropertyManager.Rule.CriteriaMustSatisfy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "any": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .any: "any"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.Rule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var isSecure: Bool?

        public init(isSecure: Bool? = nil) {
            self.isSecure = isSecure
        }
    }
}

extension Akamai.PropertyManager.Rule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomOverride: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("overrideId")
        public var overrideId: String

        public init(name: String, overrideId: String) {
            self.name = name
            self.overrideId = overrideId
        }
    }
}

extension Akamai.PropertyManager.Rule {
    public enum CriteriaMustSatisfy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case any
        case other(String)
    }
}
