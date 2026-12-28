public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionIncludes: Hashable, Sendable, JSON.Coded {
        public var includes: Akamai.PropertyManager.VersionIncludes.Includes?

        public init(includes: Akamai.PropertyManager.VersionIncludes.Includes? = nil) {
            self.includes = includes
        }
    }
}

extension Akamai.PropertyManager.VersionIncludes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Includes: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.Include]?

        public init(items: [Akamai.PropertyManager.Include]? = nil) {
            self.items = items
        }
    }
}
