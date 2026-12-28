public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var properties: Akamai.PropertyManager.Properties.PropertiesValue?

        public init(properties: Akamai.PropertyManager.Properties.PropertiesValue? = nil) {
            self.properties = properties
        }
    }
}

extension Akamai.PropertyManager.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertiesValue: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.Property]?

        public init(items: [Akamai.PropertyManager.Property]? = nil) {
            self.items = items
        }
    }
}
