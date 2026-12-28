public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationCNAME: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var target: String?

        public init(hostname: String? = nil, target: String? = nil) {
            self.hostname = hostname
            self.target = target
        }
    }
}
