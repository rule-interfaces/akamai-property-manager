public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkVersionCreation: Hashable, Sendable, JSON.Coded {
        @Named("bulkCreateId")
        public var bulkCreateId: Int64
        @Named("bulkCreateVersionSubmitDate")
        public var bulkCreateVersionSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("bulkCreateVersionsStatus")
        public var bulkCreateVersionsStatus: Akamai.PropertyManager.BulkVersionCreation.BulkCreateVersionsStatus
        @Named("bulkCreateVersionUpdateDate")
        public var bulkCreateVersionUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createPropertyVersions")
        public var createPropertyVersions: [Akamai.PropertyManager.BulkVersionCreation.CreatePropertyVersions]?
        public var message: String?

        public init(
            bulkCreateId: Int64,
            bulkCreateVersionSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            bulkCreateVersionsStatus: Akamai.PropertyManager.BulkVersionCreation.BulkCreateVersionsStatus,
            bulkCreateVersionUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createPropertyVersions: [Akamai.PropertyManager.BulkVersionCreation.CreatePropertyVersions]? = nil,
            message: String? = nil
        ) {
            self.bulkCreateId = bulkCreateId
            self.bulkCreateVersionSubmitDate = bulkCreateVersionSubmitDate
            self.bulkCreateVersionsStatus = bulkCreateVersionsStatus
            self.bulkCreateVersionUpdateDate = bulkCreateVersionUpdateDate
            self.createPropertyVersions = createPropertyVersions
            self.message = message
        }
    }
}

extension Akamai.PropertyManager.BulkVersionCreation.BulkCreateVersionsStatus {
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

extension Akamai.PropertyManager.BulkVersionCreation.CreatePropertyVersions.CreateVersionStatus {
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

extension Akamai.PropertyManager.BulkVersionCreation.CreatePropertyVersions {
    public enum CreateVersionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case submitted
        case inProgress
        case complete
        case interrupted
        case submissionError
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkVersionCreation {
    public enum BulkCreateVersionsStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case complete
        case inProgress
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkVersionCreation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePropertyVersions: Hashable, Sendable, JSON.Coded {
        @Named("createFromVersion")
        public var createFromVersion: Int64
        @Named("createVersionStatus")
        public var createVersionStatus: Akamai.PropertyManager.BulkVersionCreation.CreatePropertyVersions.CreateVersionStatus
        @Named("createVersionSubmitDate")
        public var createVersionSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createVersionUpdateDate")
        public var createVersionUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("propertyId")
        public var propertyId: String
        @Named("createFromVersionEtag")
        public var createFromVersionEtag: String?
        public var etag: String?
        @Named("propertyVersion")
        public var propertyVersion: Int64?
        @Named("propertyVersionLink")
        public var propertyVersionLink: String?

        public init(
            createFromVersion: Int64,
            createVersionStatus: Akamai.PropertyManager.BulkVersionCreation.CreatePropertyVersions.CreateVersionStatus,
            createVersionSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createVersionUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            propertyId: String,
            createFromVersionEtag: String? = nil,
            etag: String? = nil,
            propertyVersion: Int64? = nil,
            propertyVersionLink: String? = nil
        ) {
            self.createFromVersion = createFromVersion
            self.createVersionStatus = createVersionStatus
            self.createVersionSubmitDate = createVersionSubmitDate
            self.createVersionUpdateDate = createVersionUpdateDate
            self.propertyId = propertyId
            self.createFromVersionEtag = createFromVersionEtag
            self.etag = etag
            self.propertyVersion = propertyVersion
            self.propertyVersionLink = propertyVersionLink
        }
    }
}
