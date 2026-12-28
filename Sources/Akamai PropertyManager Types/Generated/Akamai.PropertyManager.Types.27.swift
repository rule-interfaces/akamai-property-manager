public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Includes: Hashable, Sendable, JSON.Coded {
        public var includes: Akamai.PropertyManager.Includes.IncludesValue?

        public init(includes: Akamai.PropertyManager.Includes.IncludesValue? = nil) {
            self.includes = includes
        }
    }
}

extension Akamai.PropertyManager.Includes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludesValue: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.Include]?

        public init(items: [Akamai.PropertyManager.Include]? = nil) {
            self.items = items
        }
    }
}
