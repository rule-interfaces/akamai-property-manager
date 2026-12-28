public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSearch: Hashable, Sendable, JSON.Coded {
        @Named("bulkSearchId")
        public var bulkSearchId: Int64
        @Named("bulkSearchQuery")
        public var bulkSearchQuery: Akamai.PropertyManager.BulkSearch.BulkSearchQuery
        public var results: [Akamai.PropertyManager.BulkSearch.Results]
        @Named("searchSubmitDate")
        public var searchSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("searchTargetStatus")
        public var searchTargetStatus: Akamai.PropertyManager.BulkSearch.SearchTargetStatus
        @Named("searchUpdateDate")
        public var searchUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bulkSearchId: Int64,
            bulkSearchQuery: Akamai.PropertyManager.BulkSearch.BulkSearchQuery,
            results: [Akamai.PropertyManager.BulkSearch.Results],
            searchSubmitDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            searchTargetStatus: Akamai.PropertyManager.BulkSearch.SearchTargetStatus,
            searchUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bulkSearchId = bulkSearchId
            self.bulkSearchQuery = bulkSearchQuery
            self.results = results
            self.searchSubmitDate = searchSubmitDate
            self.searchTargetStatus = searchTargetStatus
            self.searchUpdateDate = searchUpdateDate
        }
    }
}

extension Akamai.PropertyManager.BulkSearch.BulkSearchQuery.Syntax {
    public var description: String { rawValue }
}

extension Akamai.PropertyManager.BulkSearch.BulkSearchQuery {
    public enum Syntax: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonpath = "JSONPATH"
    }
}

extension Akamai.PropertyManager.BulkSearch.Results.IncludeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MICROSERVICES": .microservices
            case "COMMON_SETTINGS": .commonSettings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .microservices: "MICROSERVICES"
        case .commonSettings: "COMMON_SETTINGS"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkSearch.Results.ProductionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "PENDING": .pending
            case "ZONE_1": .zone1
            case "ZONE_2": .zone2
            case "ZONE_3": .zone3
            case "ABORTED": .aborted
            case "FAILED": .failed
            case "DEACTIVATED": .deactivated
            case "PENDING_DEACTIVATION": .pendingDeactivation
            case "PENDING_CANCELLATION": .pendingCancellation
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .pending: "PENDING"
        case .zone1: "ZONE_1"
        case .zone2: "ZONE_2"
        case .zone3: "ZONE_3"
        case .aborted: "ABORTED"
        case .failed: "FAILED"
        case .deactivated: "DEACTIVATED"
        case .pendingDeactivation: "PENDING_DEACTIVATION"
        case .pendingCancellation: "PENDING_CANCELLATION"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkSearch.Results.PropertyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRADITIONAL": .traditional
            case "INCLUDE": .include
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .traditional: "TRADITIONAL"
        case .include: "INCLUDE"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkSearch.Results.StagingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "PENDING": .pending
            case "ZONE_1": .zone1
            case "ZONE_2": .zone2
            case "ZONE_3": .zone3
            case "ABORTED": .aborted
            case "FAILED": .failed
            case "DEACTIVATED": .deactivated
            case "PENDING_DEACTIVATION": .pendingDeactivation
            case "PENDING_CANCELLATION": .pendingCancellation
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .pending: "PENDING"
        case .zone1: "ZONE_1"
        case .zone2: "ZONE_2"
        case .zone3: "ZONE_3"
        case .aborted: "ABORTED"
        case .failed: "FAILED"
        case .deactivated: "DEACTIVATED"
        case .pendingDeactivation: "PENDING_DEACTIVATION"
        case .pendingCancellation: "PENDING_CANCELLATION"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkSearch.Results {
    public enum IncludeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case microservices
        case commonSettings
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkSearch.Results {
    public enum ProductionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case zone1
        case zone2
        case zone3
        case aborted
        case failed
        case deactivated
        case pendingDeactivation
        case pendingCancellation
        case new
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkSearch.Results {
    public enum PropertyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case traditional
        case include
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkSearch.Results {
    public enum StagingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case zone1
        case zone2
        case zone3
        case aborted
        case failed
        case deactivated
        case pendingDeactivation
        case pendingCancellation
        case new
        case other(String)
    }
}

extension Akamai.PropertyManager.BulkSearch.SearchTargetStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SUBMITTED": .submitted
            case "COMPLETE": .complete
            case "IN_PROGRESS": .inProgress
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .submitted: "SUBMITTED"
        case .complete: "COMPLETE"
        case .inProgress: "IN_PROGRESS"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.BulkSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSearchQuery: Hashable, Sendable, JSON.Coded {
        public var match: String
        public let syntax: Akamai.PropertyManager.BulkSearch.BulkSearchQuery.Syntax
        @Named("bulkSearchQualifiers")
        public var bulkSearchQualifiers: [String]?

        public init(match: String, bulkSearchQualifiers: [String]? = nil) {
            self.match = match
            self.bulkSearchQualifiers = bulkSearchQualifiers
            self.syntax = .jsonpath
        }

        private init(match: String, syntax: Akamai.PropertyManager.BulkSearch.BulkSearchQuery.Syntax, bulkSearchQualifiers: [String]?) {
            self.match = match
            self.syntax = syntax
            self.bulkSearchQualifiers = bulkSearchQualifiers
        }
    }
}

extension Akamai.PropertyManager.BulkSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        @Named("propertyId")
        public var propertyId: String
        @Named("propertyVersion")
        public var propertyVersion: Int64
        @Named("accountId")
        public var accountId: String?
        @Named("includeId")
        public var includeId: String?
        @Named("includeName")
        public var includeName: String?
        @Named("includeType")
        public var includeType: Akamai.PropertyManager.BulkSearch.Results.IncludeType?
        @Named("includeVersion")
        public var includeVersion: Int64?
        @Named("isLatest")
        public var isLatest: Bool?
        @Named("isLocked")
        public var isLocked: Bool?
        @Named("isSecure")
        public var isSecure: Bool?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("matchLocations")
        public var matchLocations: [String]?
        @Named("productionStatus")
        public var productionStatus: Akamai.PropertyManager.BulkSearch.Results.ProductionStatus?
        @Named("propertyName")
        public var propertyName: String?
        @Named("propertyType")
        public var propertyType: Akamai.PropertyManager.BulkSearch.Results.PropertyType?
        @Named("stagingStatus")
        public var stagingStatus: Akamai.PropertyManager.BulkSearch.Results.StagingStatus?

        public init(
            propertyId: String,
            propertyVersion: Int64,
            accountId: String? = nil,
            includeId: String? = nil,
            includeName: String? = nil,
            includeType: Akamai.PropertyManager.BulkSearch.Results.IncludeType? = nil,
            includeVersion: Int64? = nil,
            isLatest: Bool? = nil,
            isLocked: Bool? = nil,
            isSecure: Bool? = nil,
            lastModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            matchLocations: [String]? = nil,
            productionStatus: Akamai.PropertyManager.BulkSearch.Results.ProductionStatus? = nil,
            propertyName: String? = nil,
            propertyType: Akamai.PropertyManager.BulkSearch.Results.PropertyType? = nil,
            stagingStatus: Akamai.PropertyManager.BulkSearch.Results.StagingStatus? = nil
        ) {
            self.propertyId = propertyId
            self.propertyVersion = propertyVersion
            self.accountId = accountId
            self.includeId = includeId
            self.includeName = includeName
            self.includeType = includeType
            self.includeVersion = includeVersion
            self.isLatest = isLatest
            self.isLocked = isLocked
            self.isSecure = isSecure
            self.lastModifiedTime = lastModifiedTime
            self.matchLocations = matchLocations
            self.productionStatus = productionStatus
            self.propertyName = propertyName
            self.propertyType = propertyType
            self.stagingStatus = stagingStatus
        }
    }
}

extension Akamai.PropertyManager.BulkSearch {
    public enum SearchTargetStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case submitted
        case complete
        case inProgress
        case error
        case other(String)
    }
}
