public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomOverride: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("displayName")
        public var displayName: String
        public var name: String
        @Named("overrideId")
        public var overrideId: String
        public let status: Akamai.PropertyManager.CustomOverride.Status
        @Named("updatedByUser")
        public var updatedByUser: String
        @Named("updatedDate")
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var xml: String?

        public init(description: String, displayName: String, name: String, overrideId: String, updatedByUser: String, updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, xml: String? = nil) {
            self.description = description
            self.displayName = displayName
            self.name = name
            self.overrideId = overrideId
            self.updatedByUser = updatedByUser
            self.updatedDate = updatedDate
            self.xml = xml
            self.status = .active
        }

        private init(
            description: String,
            displayName: String,
            name: String,
            overrideId: String,
            status: Akamai.PropertyManager.CustomOverride.Status,
            updatedByUser: String,
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            xml: String?
        ) {
            self.description = description
            self.displayName = displayName
            self.name = name
            self.overrideId = overrideId
            self.status = status
            self.updatedByUser = updatedByUser
            self.updatedDate = updatedDate
            self.xml = xml
        }
    }
}

extension Akamai.PropertyManager.CustomOverride.Status {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.CustomOverride {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active = "ACTIVE"
    }
}
