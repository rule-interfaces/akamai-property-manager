import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compliant: Hashable, Sendable, JSON.Coded {
        @Named("noncomplianceReason")
        public let noncomplianceReason: Akamai.PropertyManager.Compliant.NoncomplianceReason
        @Named("customerEmail")
        public var customerEmail: String
        @Named("peerReviewedBy")
        public var peerReviewedBy: String
        @Named("unitTested")
        public var unitTested: Bool
        @Named("ticketId")
        public var ticketId: String?

        public init(customerEmail: String, peerReviewedBy: String, unitTested: Bool, ticketId: String? = nil) {
            self.customerEmail = customerEmail
            self.peerReviewedBy = peerReviewedBy
            self.unitTested = unitTested
            self.ticketId = ticketId
            self.noncomplianceReason = .none
        }

        private init(noncomplianceReason: Akamai.PropertyManager.Compliant.NoncomplianceReason, customerEmail: String, peerReviewedBy: String, unitTested: Bool, ticketId: String?) {
            self.noncomplianceReason = noncomplianceReason
            self.customerEmail = customerEmail
            self.peerReviewedBy = peerReviewedBy
            self.unitTested = unitTested
            self.ticketId = ticketId
        }
    }
}

extension Akamai.PropertyManager.Compliant.NoncomplianceReason {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.Compliant {
    public enum NoncomplianceReason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none = "NONE"
    }
}
