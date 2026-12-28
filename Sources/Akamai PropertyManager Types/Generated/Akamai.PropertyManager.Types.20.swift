public import JSON

extension Akamai.PropertyManager {
    public enum ComplianceRecord: Hashable, Sendable, JSON.Coded {
        indirect case compliant(Akamai.PropertyManager.Compliant)
        indirect case otherNoncompliance(Akamai.PropertyManager.OtherNoncompliance)
        indirect case noProductionTraffic(Akamai.PropertyManager.NoProductionTraffic)
        indirect case emergency(Akamai.PropertyManager.Emergency)
        case other(JSON)
    }
}

extension Akamai.PropertyManager.ComplianceRecord {
    public static var coder: Akamai.PropertyManager.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["noncomplianceReason"] == .string("NONE") { return .compliant(try Akamai.PropertyManager.Compliant.coder.parse(json: json)) }
                if json.isObject && json["noncomplianceReason"] == .string("OTHER") { return .otherNoncompliance(try Akamai.PropertyManager.OtherNoncompliance.coder.parse(json: json)) }
                if json.isObject && json["noncomplianceReason"] == .string("NO_PRODUCTION_TRAFFIC") {
                    return .noProductionTraffic(try Akamai.PropertyManager.NoProductionTraffic.coder.parse(json: json))
                }
                if json.isObject && json["noncomplianceReason"] == .string("EMERGENCY") { return .emergency(try Akamai.PropertyManager.Emergency.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .compliant(let value): try Akamai.PropertyManager.Compliant.coder.json(value)
                case .otherNoncompliance(let value): try Akamai.PropertyManager.OtherNoncompliance.coder.json(value)
                case .noProductionTraffic(let value): try Akamai.PropertyManager.NoProductionTraffic.coder.json(value)
                case .emergency(let value): try Akamai.PropertyManager.Emergency.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
