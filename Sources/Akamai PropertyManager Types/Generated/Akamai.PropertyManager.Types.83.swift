import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidatedVersion: Hashable, Sendable, JSON.Coded {
        @Named("hasValidationError")
        public var hasValidationError: Bool
        @Named("hasValidationWarning")
        public var hasValidationWarning: Bool
        @Named("propertyName")
        public var propertyName: String
        @Named("validationResultsLink")
        public var validationResultsLink: String
        @Named("versionId")
        public var versionId: Int64
        @Named("versionNumber")
        public var versionNumber: Int64

        public init(hasValidationError: Bool, hasValidationWarning: Bool, propertyName: String, validationResultsLink: String, versionId: Int64, versionNumber: Int64) {
            self.hasValidationError = hasValidationError
            self.hasValidationWarning = hasValidationWarning
            self.propertyName = propertyName
            self.validationResultsLink = validationResultsLink
            self.versionId = versionId
            self.versionNumber = versionNumber
        }
    }
}
