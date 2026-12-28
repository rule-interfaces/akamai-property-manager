public import Akamai
public import IETF_RFC_9110

extension Akamai.PropertyManager {
    public enum Failure: Swift.Error, Hashable, Sendable {
        indirect case refused(IETF.RFC.`9110`.Status, Akamai.PropertyManager.Problem?)
        case unreachable
        case unreadable
    }
}
