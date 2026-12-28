import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MutualTLS: Hashable, Sendable, JSON.Coded {
        @Named("caSetId")
        public var caSetId: String?
        @Named("caSetLink")
        public var caSetLink: String?
        @Named("checkClientOcsp")
        public var checkClientOcsp: Bool?
        @Named("sendCaSetClient")
        public var sendCaSetClient: Bool?

        public init(caSetId: String? = nil, caSetLink: String? = nil, checkClientOcsp: Bool? = nil, sendCaSetClient: Bool? = nil) {
            self.caSetId = caSetId
            self.caSetLink = caSetLink
            self.checkClientOcsp = checkClientOcsp
            self.sendCaSetClient = sendCaSetClient
        }
    }
}
