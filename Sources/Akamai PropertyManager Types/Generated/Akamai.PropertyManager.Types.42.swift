public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Problem: Hashable, Sendable, JSON.Coded {
        public var type: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var detail: String?
        public var instance: String?
        @Named("instanceKey")
        public var instanceKey: String?
        public var limit: Int64?
        @Named("limitKey")
        public var limitKey: String?
        public var remaining: Int64?
        public var status: Int64?
        public var title: String?
        public var details: JSON?
        @Named("messageId")
        public var messageId: String?
        public var params: [String]?
        public var result: String?
        @Named("behaviorName")
        public var behaviorName: String?
        @Named("errorLocation")
        public var errorLocation: String?
        public var errors: [Akamai.PropertyManager.Problem]?
        public var warnings: [Akamai.PropertyManager.Problem]?
        @Named("redirectLink")
        public var redirectLink: String?
        @Named("activationLink")
        public var activationLink: String?

        public init(
            type: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            detail: String? = nil,
            instance: String? = nil,
            instanceKey: String? = nil,
            limit: Int64? = nil,
            limitKey: String? = nil,
            remaining: Int64? = nil,
            status: Int64? = nil,
            title: String? = nil,
            details: JSON? = nil,
            messageId: String? = nil,
            params: [String]? = nil,
            result: String? = nil,
            behaviorName: String? = nil,
            errorLocation: String? = nil,
            errors: [Akamai.PropertyManager.Problem]? = nil,
            warnings: [Akamai.PropertyManager.Problem]? = nil,
            redirectLink: String? = nil,
            activationLink: String? = nil
        ) {
            self.type = type
            self.detail = detail
            self.instance = instance
            self.instanceKey = instanceKey
            self.limit = limit
            self.limitKey = limitKey
            self.remaining = remaining
            self.status = status
            self.title = title
            self.details = details
            self.messageId = messageId
            self.params = params
            self.result = result
            self.behaviorName = behaviorName
            self.errorLocation = errorLocation
            self.errors = errors
            self.warnings = warnings
            self.redirectLink = redirectLink
            self.activationLink = activationLink
        }
    }
}
