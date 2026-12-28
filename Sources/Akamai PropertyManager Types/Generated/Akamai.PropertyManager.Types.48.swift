public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CPCode: Hashable, Sendable, JSON.Coded {
        @Named("cpcodeId")
        public var cpcodeId: String
        @Named("cpcodeName")
        public var cpcodeName: String
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("productIds")
        public var productIds: [String]

        public init(cpcodeId: String, cpcodeName: String, createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, productIds: [String]) {
            self.cpcodeId = cpcodeId
            self.cpcodeName = cpcodeName
            self.createdDate = createdDate
            self.productIds = productIds
        }
    }
}
