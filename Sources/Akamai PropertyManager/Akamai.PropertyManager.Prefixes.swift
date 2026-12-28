public import Akamai
public import IETF_RFC_9110

extension Akamai.PropertyManager {
    public enum Prefixes: Hashable, Sendable {
        case shown
        case omitted
    }
}

extension Akamai.PropertyManager.Prefixes {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "PAPI-Use-Prefixes") }

    public var text: String {
        switch self {
        case .shown: "true"
        case .omitted: "false"
        }
    }
}
