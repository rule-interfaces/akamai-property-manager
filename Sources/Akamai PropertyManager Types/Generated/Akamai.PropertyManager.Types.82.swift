import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FallbackInfo: Hashable, Sendable, JSON.Coded {
        @Named("canFastFallback")
        public var canFastFallback: Bool
        @Named("fallbackVersion")
        public var fallbackVersion: Int64
        @Named("fastFallbackAttempted")
        public var fastFallbackAttempted: Bool
        @Named("fastFallbackExpirationTime")
        public var fastFallbackExpirationTime: Int64
        @Named("steadyStateTime")
        public var steadyStateTime: Int64
        @Named("fastFallbackRecoveryState")
        public var fastFallbackRecoveryState: String?
        @Named("propertyVersion")
        public var propertyVersion: Int64?

        public init(
            canFastFallback: Bool,
            fallbackVersion: Int64,
            fastFallbackAttempted: Bool,
            fastFallbackExpirationTime: Int64,
            steadyStateTime: Int64,
            fastFallbackRecoveryState: String? = nil,
            propertyVersion: Int64? = nil
        ) {
            self.canFastFallback = canFastFallback
            self.fallbackVersion = fallbackVersion
            self.fastFallbackAttempted = fastFallbackAttempted
            self.fastFallbackExpirationTime = fastFallbackExpirationTime
            self.steadyStateTime = steadyStateTime
            self.fastFallbackRecoveryState = fastFallbackRecoveryState
            self.propertyVersion = propertyVersion
        }
    }
}
