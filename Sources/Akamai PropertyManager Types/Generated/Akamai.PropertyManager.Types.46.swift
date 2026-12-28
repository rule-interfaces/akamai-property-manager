public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchRemoval: Hashable, Sendable, JSON.Coded {
        public let op: Akamai.PropertyManager.PatchRemoval.Op
        public var path: String

        public init(path: String) {
            self.path = path
            self.op = .remove
        }

        private init(op: Akamai.PropertyManager.PatchRemoval.Op, path: String) {
            self.op = op
            self.path = path
        }
    }
}

extension Akamai.PropertyManager.PatchRemoval.Op {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.PatchRemoval {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case remove
    }
}
