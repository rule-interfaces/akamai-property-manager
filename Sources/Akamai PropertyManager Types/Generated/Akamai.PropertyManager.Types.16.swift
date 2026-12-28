public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostnameHistory: Hashable, Sendable, JSON.Coded {
        public var history: Akamai.PropertyManager.HostnameHistory.History?
        public var hostname: String?

        public init(history: Akamai.PropertyManager.HostnameHistory.History? = nil, hostname: String? = nil) {
            self.history = history
            self.hostname = hostname
        }
    }
}

extension Akamai.PropertyManager.HostnameHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct History: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.HostnameChange]?

        public init(items: [Akamai.PropertyManager.HostnameChange]? = nil) {
            self.items = items
        }
    }
}
