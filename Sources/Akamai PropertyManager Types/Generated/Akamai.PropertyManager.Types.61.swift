import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Emergency: Hashable, Sendable, JSON.Coded {
        @Named("noncomplianceReason")
        public let noncomplianceReason: Akamai.PropertyManager.Emergency.NoncomplianceReason
        @Named("ticketId")
        public var ticketId: String?

        public init(ticketId: String? = nil) {
            self.ticketId = ticketId
            self.noncomplianceReason = .emergency
        }

        private init(noncomplianceReason: Akamai.PropertyManager.Emergency.NoncomplianceReason, ticketId: String?) {
            self.noncomplianceReason = noncomplianceReason
            self.ticketId = ticketId
        }
    }
}

extension Akamai.PropertyManager.Emergency.NoncomplianceReason {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.Emergency {
    public enum NoncomplianceReason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emergency = "EMERGENCY"
    }
}
