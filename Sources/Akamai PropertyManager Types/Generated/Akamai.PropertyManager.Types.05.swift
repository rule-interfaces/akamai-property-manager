public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkPatch: Hashable, Sendable, JSON.Coded {
        @Named("bulkPatchId")
        public var bulkPatchId: Int64
        @Named("bulkPatchStatus")
        public var bulkPatchStatus: Akamai.PropertyManager.BulkPatch.BulkPatchStatus
        @Named("bulkPatchSubmitDate")
        public var bulkPatchSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("patchPropertyVersions")
        public var patchPropertyVersions: [Akamai.PropertyManager.BulkPatch.PatchPropertyVersions]
        @Named("bulkPatchUpdateDate")
        public var bulkPatchUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?

        public init(
            bulkPatchId: Int64,
            bulkPatchStatus: Akamai.PropertyManager.BulkPatch.BulkPatchStatus,
            bulkPatchSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            patchPropertyVersions: [Akamai.PropertyManager.BulkPatch.PatchPropertyVersions],
            bulkPatchUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil
        ) {
            self.bulkPatchId = bulkPatchId
            self.bulkPatchStatus = bulkPatchStatus
            self.bulkPatchSubmitDate = bulkPatchSubmitDate
            self.patchPropertyVersions = patchPropertyVersions
            self.bulkPatchUpdateDate = bulkPatchUpdateDate
            self.message = message
        }
    }
}

extension Akamai.PropertyManager.BulkPatch.BulkPatchStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETE": .complete
            case "IN_PROGRESS": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .complete: "COMPLETE"
        case .inProgress: "IN_PROGRESS"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkPatch.PatchPropertyVersions.PatchPropertyVersionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SUBMITTED": .submitted
            case "IN_PROGRESS": .inProgress
            case "COMPLETE": .complete
            case "INTERRUPTED": .interrupted
            case "SUBMISSION_ERROR": .submissionError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .submitted: "SUBMITTED"
        case .inProgress: "IN_PROGRESS"
        case .complete: "COMPLETE"
        case .interrupted: "INTERRUPTED"
        case .submissionError: "SUBMISSION_ERROR"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkPatch.PatchPropertyVersions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PapiErrors: Hashable, Sendable, JSON.Coded {
        public var detail: String?
        @Named("errorLocation")
        public var errorLocation: String?
        public var instance: String?
        public var title: String?
        public var type: String?

        public init(detail: String? = nil, errorLocation: String? = nil, instance: String? = nil, title: String? = nil, type: String? = nil) {
            self.detail = detail
            self.errorLocation = errorLocation
            self.instance = instance
            self.title = title
            self.type = type
        }
    }
}

extension Akamai.PropertyManager.BulkPatch.PatchPropertyVersions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PapiWarnings: Hashable, Sendable, JSON.Coded {
        public var detail: String?
        @Named("errorLocation")
        public var errorLocation: String?
        public var instance: String?
        public var title: String?
        public var type: String?

        public init(detail: String? = nil, errorLocation: String? = nil, instance: String? = nil, title: String? = nil, type: String? = nil) {
            self.detail = detail
            self.errorLocation = errorLocation
            self.instance = instance
            self.title = title
            self.type = type
        }
    }
}

extension Akamai.PropertyManager.BulkPatch.PatchPropertyVersions {
    public enum PatchPropertyVersionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case submitted
        case inProgress
        case complete
        case interrupted
        case submissionError
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkPatch {
    public enum BulkPatchStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case complete
        case inProgress
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkPatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchPropertyVersions: Hashable, Sendable, JSON.Coded {
        @Named("patchPropertyId")
        public var patchPropertyId: String
        @Named("patchPropertyVersion")
        public var patchPropertyVersion: Int64
        public var patches: [Akamai.PropertyManager.PatchOperation]
        public var etag: String?
        @Named("fatalError")
        public var fatalError: String?
        @Named("papiErrors")
        public var papiErrors: [Akamai.PropertyManager.BulkPatch.PatchPropertyVersions.PapiErrors]?
        @Named("papiWarnings")
        public var papiWarnings: [Akamai.PropertyManager.BulkPatch.PatchPropertyVersions.PapiWarnings]?
        @Named("patchPropertyVersionStatus")
        public var patchPropertyVersionStatus: Akamai.PropertyManager.BulkPatch.PatchPropertyVersions.PatchPropertyVersionStatus?
        @Named("patchSubmitDate")
        public var patchSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("patchUpdateDate")
        public var patchUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("propertyVersionRulesLink")
        public var propertyVersionRulesLink: String?

        public init(
            patchPropertyId: String,
            patchPropertyVersion: Int64,
            patches: [Akamai.PropertyManager.PatchOperation],
            etag: String? = nil,
            fatalError: String? = nil,
            papiErrors: [Akamai.PropertyManager.BulkPatch.PatchPropertyVersions.PapiErrors]? = nil,
            papiWarnings: [Akamai.PropertyManager.BulkPatch.PatchPropertyVersions.PapiWarnings]? = nil,
            patchPropertyVersionStatus: Akamai.PropertyManager.BulkPatch.PatchPropertyVersions.PatchPropertyVersionStatus? = nil,
            patchSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            patchUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            propertyVersionRulesLink: String? = nil
        ) {
            self.patchPropertyId = patchPropertyId
            self.patchPropertyVersion = patchPropertyVersion
            self.patches = patches
            self.etag = etag
            self.fatalError = fatalError
            self.papiErrors = papiErrors
            self.papiWarnings = papiWarnings
            self.patchPropertyVersionStatus = patchPropertyVersionStatus
            self.patchSubmitDate = patchSubmitDate
            self.patchUpdateDate = patchUpdateDate
            self.propertyVersionRulesLink = propertyVersionRulesLink
        }
    }
}
