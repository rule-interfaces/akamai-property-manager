public import JSON

extension Akamai.PropertyManager {
    public enum PatchOperation: Hashable, Sendable, JSON.Coded {
        indirect case patchWrite(Akamai.PropertyManager.PatchWrite)
        indirect case patchTransfer(Akamai.PropertyManager.PatchTransfer)
        indirect case patchRemoval(Akamai.PropertyManager.PatchRemoval)
        case other(JSON)
    }
}

extension Akamai.PropertyManager.PatchOperation {
    public static var coder: Akamai.PropertyManager.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("remove") { return .patchRemoval(try Akamai.PropertyManager.PatchRemoval.coder.parse(json: json)) }
                if json.isObject && Akamai.PropertyManager.has(json, ["op", "path", "value"]) { return .patchWrite(try Akamai.PropertyManager.PatchWrite.coder.parse(json: json)) }
                if json.isObject && Akamai.PropertyManager.has(json, ["op", "path", "from"]) { return .patchTransfer(try Akamai.PropertyManager.PatchTransfer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .patchWrite(let value): try Akamai.PropertyManager.PatchWrite.coder.json(value)
                case .patchTransfer(let value): try Akamai.PropertyManager.PatchTransfer.coder.json(value)
                case .patchRemoval(let value): try Akamai.PropertyManager.PatchRemoval.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
