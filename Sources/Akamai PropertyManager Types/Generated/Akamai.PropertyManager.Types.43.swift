public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitCommit: Hashable, Sendable, JSON.Coded {
        public var branch: String
        @Named("buildDate")
        public var buildDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("commitDate")
        public var commitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("commitId")
        public var commitId: String

        public init(branch: String, buildDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, commitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, commitId: String) {
            self.branch = branch
            self.buildDate = buildDate
            self.commitDate = commitDate
            self.commitId = commitId
        }
    }
}
