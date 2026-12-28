import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostnameBucketChange: Hashable, Sendable, JSON.Coded {
        @Named("activationId")
        public var activationId: String
        @Named("activationLink")
        public var activationLink: String
        public var hostnames: [Akamai.PropertyManager.BucketHostname]?

        public init(activationId: String, activationLink: String, hostnames: [Akamai.PropertyManager.BucketHostname]? = nil) {
            self.activationId = activationId
            self.activationLink = activationLink
            self.hostnames = hostnames
        }
    }
}
