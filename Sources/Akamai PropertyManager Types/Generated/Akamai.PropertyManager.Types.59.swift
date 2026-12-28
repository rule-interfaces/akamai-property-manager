import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtherNoncompliance: Hashable, Sendable, JSON.Coded {
        @Named("noncomplianceReason")
        public let noncomplianceReason: Akamai.PropertyManager.OtherNoncompliance.NoncomplianceReason
        @Named("otherNoncomplianceReason")
        public var otherNoncomplianceReason: String
        @Named("ticketId")
        public var ticketId: String?

        public init(otherNoncomplianceReason: String, ticketId: String? = nil) {
            self.otherNoncomplianceReason = otherNoncomplianceReason
            self.ticketId = ticketId
            self.noncomplianceReason = .other
        }

        private init(noncomplianceReason: Akamai.PropertyManager.OtherNoncompliance.NoncomplianceReason, otherNoncomplianceReason: String, ticketId: String?) {
            self.noncomplianceReason = noncomplianceReason
            self.otherNoncomplianceReason = otherNoncomplianceReason
            self.ticketId = ticketId
        }
    }
}

extension Akamai.PropertyManager.OtherNoncompliance.NoncomplianceReason {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.OtherNoncompliance {
    public enum NoncomplianceReason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case other = "OTHER"
    }
}
