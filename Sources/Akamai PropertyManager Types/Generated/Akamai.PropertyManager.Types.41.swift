public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResults: Hashable, Sendable, JSON.Coded {
        public var versions: Akamai.PropertyManager.SearchResults.Versions

        public init(versions: Akamai.PropertyManager.SearchResults.Versions) {
            self.versions = versions
        }
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items.ProductionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "PENDING": .pending
            case "ABORTED": .aborted
            case "DEACTIVATED": .deactivated
            case "PENDING_DEACTIVATION": .pendingDeactivation
            case "PENDING_CANCELLATION": .pendingCancellation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .pending: "PENDING"
        case .aborted: "ABORTED"
        case .deactivated: "DEACTIVATED"
        case .pendingDeactivation: "PENDING_DEACTIVATION"
        case .pendingCancellation: "PENDING_CANCELLATION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items.StagingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "PENDING": .pending
            case "ABORTED": .aborted
            case "DEACTIVATED": .deactivated
            case "PENDING_DEACTIVATION": .pendingDeactivation
            case "PENDING_CANCELLATION": .pendingCancellation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .pending: "PENDING"
        case .aborted: "ABORTED"
        case .deactivated: "DEACTIVATED"
        case .pendingDeactivation: "PENDING_DEACTIVATION"
        case .pendingCancellation: "PENDING_CANCELLATION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items.IncludeType {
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

extension Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items.ProductionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "PENDING": .pending
            case "ABORTED": .aborted
            case "DEACTIVATED": .deactivated
            case "PENDING_DEACTIVATION": .pendingDeactivation
            case "PENDING_CANCELLATION": .pendingCancellation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .pending: "PENDING"
        case .aborted: "ABORTED"
        case .deactivated: "DEACTIVATED"
        case .pendingDeactivation: "PENDING_DEACTIVATION"
        case .pendingCancellation: "PENDING_CANCELLATION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items.StagingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "PENDING": .pending
            case "ABORTED": .aborted
            case "DEACTIVATED": .deactivated
            case "PENDING_DEACTIVATION": .pendingDeactivation
            case "PENDING_CANCELLATION": .pendingCancellation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .pending: "PENDING"
        case .aborted: "ABORTED"
        case .deactivated: "DEACTIVATED"
        case .pendingDeactivation: "PENDING_DEACTIVATION"
        case .pendingCancellation: "PENDING_CANCELLATION"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items {
    public enum IncludeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case microservices
        case commonSettings
        case other(String)
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items {
    public enum ProductionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case aborted
        case deactivated
        case pendingDeactivation
        case pendingCancellation
        case other(String)
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items {
    public enum StagingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case aborted
        case deactivated
        case pendingDeactivation
        case pendingCancellation
        case other(String)
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("assetId")
        public var assetId: String
        @Named("contractId")
        public var contractId: String
        @Named("groupId")
        public var groupId: String
        @Named("productionStatus")
        public var productionStatus: Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items.ProductionStatus
        @Named("stagingStatus")
        public var stagingStatus: Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items.StagingStatus
        @Named("updatedByUser")
        public var updatedByUser: String
        @Named("updatedDate")
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("edgeHostname")
        public var edgeHostname: String?
        public var hostname: String?
        @Named("includeId")
        public var includeId: String?
        @Named("includeName")
        public var includeName: String?
        @Named("includeType")
        public var includeType: Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items.IncludeType?
        @Named("includeVersion")
        public var includeVersion: Int64?
        @Named("propertyId")
        public var propertyId: String?
        @Named("propertyName")
        public var propertyName: String?
        @Named("propertyVersion")
        public var propertyVersion: Int64?

        public init(
            accountId: String,
            assetId: String,
            contractId: String,
            groupId: String,
            productionStatus: Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items.ProductionStatus,
            stagingStatus: Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items.StagingStatus,
            updatedByUser: String,
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            edgeHostname: String? = nil,
            hostname: String? = nil,
            includeId: String? = nil,
            includeName: String? = nil,
            includeType: Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items.IncludeType? = nil,
            includeVersion: Int64? = nil,
            propertyId: String? = nil,
            propertyName: String? = nil,
            propertyVersion: Int64? = nil
        ) {
            self.accountId = accountId
            self.assetId = assetId
            self.contractId = contractId
            self.groupId = groupId
            self.productionStatus = productionStatus
            self.stagingStatus = stagingStatus
            self.updatedByUser = updatedByUser
            self.updatedDate = updatedDate
            self.edgeHostname = edgeHostname
            self.hostname = hostname
            self.includeId = includeId
            self.includeName = includeName
            self.includeType = includeType
            self.includeVersion = includeVersion
            self.propertyId = propertyId
            self.propertyName = propertyName
            self.propertyVersion = propertyVersion
        }
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items {
    public enum ProductionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case aborted
        case deactivated
        case pendingDeactivation
        case pendingCancellation
        case other(String)
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items {
    public enum StagingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case aborted
        case deactivated
        case pendingDeactivation
        case pendingCancellation
        case other(String)
    }
}

extension Akamai.PropertyManager.SearchResults.Versions.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items]?

        public init(items: [Akamai.PropertyManager.SearchResults.Versions.Items.Versions.Items]? = nil) {
            self.items = items
        }
    }
}

extension Akamai.PropertyManager.SearchResults.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("assetId")
        public var assetId: String?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("includeId")
        public var includeId: String?
        @Named("includeName")
        public var includeName: String?
        @Named("productionStatus")
        public var productionStatus: Akamai.PropertyManager.SearchResults.Versions.Items.ProductionStatus?
        @Named("propertyId")
        public var propertyId: String?
        @Named("propertyName")
        public var propertyName: String?
        @Named("propertyVersion")
        public var propertyVersion: Int64?
        @Named("stagingStatus")
        public var stagingStatus: Akamai.PropertyManager.SearchResults.Versions.Items.StagingStatus?
        @Named("updatedByUser")
        public var updatedByUser: String?
        @Named("updatedDate")
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var versions: Akamai.PropertyManager.SearchResults.Versions.Items.Versions?

        public init(
            accountId: String? = nil,
            assetId: String? = nil,
            contractId: String? = nil,
            groupId: String? = nil,
            includeId: String? = nil,
            includeName: String? = nil,
            productionStatus: Akamai.PropertyManager.SearchResults.Versions.Items.ProductionStatus? = nil,
            propertyId: String? = nil,
            propertyName: String? = nil,
            propertyVersion: Int64? = nil,
            stagingStatus: Akamai.PropertyManager.SearchResults.Versions.Items.StagingStatus? = nil,
            updatedByUser: String? = nil,
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            versions: Akamai.PropertyManager.SearchResults.Versions.Items.Versions? = nil
        ) {
            self.accountId = accountId
            self.assetId = assetId
            self.contractId = contractId
            self.groupId = groupId
            self.includeId = includeId
            self.includeName = includeName
            self.productionStatus = productionStatus
            self.propertyId = propertyId
            self.propertyName = propertyName
            self.propertyVersion = propertyVersion
            self.stagingStatus = stagingStatus
            self.updatedByUser = updatedByUser
            self.updatedDate = updatedDate
            self.versions = versions
        }
    }
}

extension Akamai.PropertyManager.SearchResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.SearchResults.Versions.Items]

        public init(items: [Akamai.PropertyManager.SearchResults.Versions.Items]) {
            self.items = items
        }
    }
}
