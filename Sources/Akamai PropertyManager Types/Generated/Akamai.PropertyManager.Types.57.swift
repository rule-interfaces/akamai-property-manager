import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivationValidation: Hashable, Sendable, JSON.Coded {
        @Named("validationSummary")
        public var validationSummary: Akamai.PropertyManager.ActivationValidation.ValidationSummary
        public var network: Akamai.PropertyManager.ActivationValidation.Network?
        @Named("validationErrorItemList")
        public var validationErrorItemList: Akamai.PropertyManager.ActivationValidation.ValidationErrorItemList?
        @Named("validationProgressItemList")
        public var validationProgressItemList: Akamai.PropertyManager.ActivationValidation.ValidationProgressItemList?

        public init(
            validationSummary: Akamai.PropertyManager.ActivationValidation.ValidationSummary,
            network: Akamai.PropertyManager.ActivationValidation.Network? = nil,
            validationErrorItemList: Akamai.PropertyManager.ActivationValidation.ValidationErrorItemList? = nil,
            validationProgressItemList: Akamai.PropertyManager.ActivationValidation.ValidationProgressItemList? = nil
        ) {
            self.validationSummary = validationSummary
            self.network = network
            self.validationErrorItemList = validationErrorItemList
            self.validationProgressItemList = validationProgressItemList
        }
    }
}

extension Akamai.PropertyManager.ActivationValidation.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STAGING": .staging
            case "PRODUCTION": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .staging: "STAGING"
        case .production: "PRODUCTION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.ActivationValidation.ValidationSummary.MessageState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECEIVED": .received
            case "VALIDATION_IN_PROGRESS": .validationInProgress
            case "CONFLICT": .conflict
            case "CUSTOMER_ABORT": .customerAbort
            case "VALIDATION_ERROR_ABORT": .validationErrorAbort
            case "HTTP_CLIENT_ERROR": .httpClientError
            case "HTTP_SYS_ERROR": .httpSysError
            case "HTTP_SYS_ERROR_EXPIRED": .httpSysErrorExpired
            case "RETRY_SUBMITTED": .retrySubmitted
            case "SUBMITTED_FOR_ACTIVATION": .submittedForActivation
            case "SUBMITTED_TO_FMA": .submittedToFma
            case "SUBMITTED_TO_FMA_IN_PROGRESS": .submittedToFmaInProgress
            case "VALIDATION_PASSED": .validationPassed
            case "VALIDATION_PASSED_WITH_WARNINGS": .validationPassedWithWarnings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .received: "RECEIVED"
        case .validationInProgress: "VALIDATION_IN_PROGRESS"
        case .conflict: "CONFLICT"
        case .customerAbort: "CUSTOMER_ABORT"
        case .validationErrorAbort: "VALIDATION_ERROR_ABORT"
        case .httpClientError: "HTTP_CLIENT_ERROR"
        case .httpSysError: "HTTP_SYS_ERROR"
        case .httpSysErrorExpired: "HTTP_SYS_ERROR_EXPIRED"
        case .retrySubmitted: "RETRY_SUBMITTED"
        case .submittedForActivation: "SUBMITTED_FOR_ACTIVATION"
        case .submittedToFma: "SUBMITTED_TO_FMA"
        case .submittedToFmaInProgress: "SUBMITTED_TO_FMA_IN_PROGRESS"
        case .validationPassed: "VALIDATION_PASSED"
        case .validationPassedWithWarnings: "VALIDATION_PASSED_WITH_WARNINGS"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.ActivationValidation.ValidationSummary {
    public enum MessageState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case received
        case validationInProgress
        case conflict
        case customerAbort
        case validationErrorAbort
        case httpClientError
        case httpSysError
        case httpSysErrorExpired
        case retrySubmitted
        case submittedForActivation
        case submittedToFma
        case submittedToFmaInProgress
        case validationPassed
        case validationPassedWithWarnings
        case other(String)
    }
}

extension Akamai.PropertyManager.ActivationValidation {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}

extension Akamai.PropertyManager.ActivationValidation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationErrorItemList: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.ValidatedVersion]

        public init(items: [Akamai.PropertyManager.ValidatedVersion]) {
            self.items = items
        }
    }
}

extension Akamai.PropertyManager.ActivationValidation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationSummary: Hashable, Sendable, JSON.Coded {
        @Named("completePercent")
        public var completePercent: Double?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("hasClientError")
        public var hasClientError: Bool?
        @Named("hasSystemError")
        public var hasSystemError: Bool?
        @Named("hasValidationError")
        public var hasValidationError: Bool?
        @Named("hasValidationWarning")
        public var hasValidationWarning: Bool?
        @Named("messageState")
        public var messageState: Akamai.PropertyManager.ActivationValidation.ValidationSummary.MessageState?

        public init(
            completePercent: Double? = nil,
            errorMessage: String? = nil,
            hasClientError: Bool? = nil,
            hasSystemError: Bool? = nil,
            hasValidationError: Bool? = nil,
            hasValidationWarning: Bool? = nil,
            messageState: Akamai.PropertyManager.ActivationValidation.ValidationSummary.MessageState? = nil
        ) {
            self.completePercent = completePercent
            self.errorMessage = errorMessage
            self.hasClientError = hasClientError
            self.hasSystemError = hasSystemError
            self.hasValidationError = hasValidationError
            self.hasValidationWarning = hasValidationWarning
            self.messageState = messageState
        }
    }
}

extension Akamai.PropertyManager.ActivationValidation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationProgressItemList: Hashable, Sendable, JSON.Coded {
        @Named("errorItemsList")
        public var errorItemsList: [Akamai.PropertyManager.ValidatedVersion]?

        public init(errorItemsList: [Akamai.PropertyManager.ValidatedVersion]? = nil) {
            self.errorItemsList = errorItemsList
        }
    }
}
