import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoProductionTraffic: Hashable, Sendable, JSON.Coded {
        @Named("noncomplianceReason")
        public let noncomplianceReason: Akamai.PropertyManager.NoProductionTraffic.NoncomplianceReason
        @Named("ticketId")
        public var ticketId: String?

        public init(ticketId: String? = nil) {
            self.ticketId = ticketId
            self.noncomplianceReason = .noProductionTraffic
        }

        private init(noncomplianceReason: Akamai.PropertyManager.NoProductionTraffic.NoncomplianceReason, ticketId: String?) {
            self.noncomplianceReason = noncomplianceReason
            self.ticketId = ticketId
        }
    }
}

extension Akamai.PropertyManager.NoProductionTraffic.NoncomplianceReason {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.NoProductionTraffic {
    public enum NoncomplianceReason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noProductionTraffic = "NO_PRODUCTION_TRAFFIC"
    }
}
