public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomBehavior: Hashable, Sendable, JSON.Coded {
        @Named("behaviorId")
        public var behaviorId: String
        public var description: String
        @Named("displayName")
        public var displayName: String
        public var name: String
        public let status: Akamai.PropertyManager.CustomBehavior.Status
        @Named("updatedByUser")
        public var updatedByUser: String
        @Named("updatedDate")
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var xml: String?

        public init(behaviorId: String, description: String, displayName: String, name: String, updatedByUser: String, updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, xml: String? = nil) {
            self.behaviorId = behaviorId
            self.description = description
            self.displayName = displayName
            self.name = name
            self.updatedByUser = updatedByUser
            self.updatedDate = updatedDate
            self.xml = xml
            self.status = .active
        }

        private init(
            behaviorId: String,
            description: String,
            displayName: String,
            name: String,
            status: Akamai.PropertyManager.CustomBehavior.Status,
            updatedByUser: String,
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            xml: String?
        ) {
            self.behaviorId = behaviorId
            self.description = description
            self.displayName = displayName
            self.name = name
            self.status = status
            self.updatedByUser = updatedByUser
            self.updatedDate = updatedDate
            self.xml = xml
        }
    }
}

extension Akamai.PropertyManager.CustomBehavior.Status {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.CustomBehavior {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active = "ACTIVE"
    }
}
