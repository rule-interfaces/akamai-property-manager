public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchWrite: Hashable, Sendable, JSON.Coded {
        public var op: Akamai.PropertyManager.PatchWrite.Op
        public var path: String
        public var value: JSON

        public init(op: Akamai.PropertyManager.PatchWrite.Op, path: String, value: JSON) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension Akamai.PropertyManager.PatchWrite.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "replace": .replace
            case "test": .test
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .replace: "replace"
        case .test: "test"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.PatchWrite {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case replace
        case test
        case other(String)
    }
}
