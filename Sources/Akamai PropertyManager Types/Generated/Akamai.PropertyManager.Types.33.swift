import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyHostnames: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("availableSort")
        public var availableSort: [Akamai.PropertyManager.PropertyHostnames.AvailableSort]?
        @Named("contractId")
        public var contractId: String?
        @Named("currentSort")
        public var currentSort: Akamai.PropertyManager.PropertyHostnames.CurrentSort?
        @Named("defaultSort")
        public var defaultSort: String?
        @Named("groupId")
        public var groupId: String?
        public var hostnames: Akamai.PropertyManager.PropertyHostnames.Hostnames?
        @Named("propertyId")
        public var propertyId: String?
        @Named("propertyName")
        public var propertyName: String?

        public init(
            accountId: String? = nil,
            availableSort: [Akamai.PropertyManager.PropertyHostnames.AvailableSort]? = nil,
            contractId: String? = nil,
            currentSort: Akamai.PropertyManager.PropertyHostnames.CurrentSort? = nil,
            defaultSort: String? = nil,
            groupId: String? = nil,
            hostnames: Akamai.PropertyManager.PropertyHostnames.Hostnames? = nil,
            propertyId: String? = nil,
            propertyName: String? = nil
        ) {
            self.accountId = accountId
            self.availableSort = availableSort
            self.contractId = contractId
            self.currentSort = currentSort
            self.defaultSort = defaultSort
            self.groupId = groupId
            self.hostnames = hostnames
            self.propertyId = propertyId
            self.propertyName = propertyName
        }
    }
}

extension Akamai.PropertyManager.PropertyHostnames.AvailableSort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hostname:a": .hostnameA
            case "hostname:d": .hostnameD
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hostnameA: "hostname:a"
        case .hostnameD: "hostname:d"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.PropertyHostnames.CurrentSort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hostname:a": .hostnameA
            case "hostname:d": .hostnameD
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hostnameA: "hostname:a"
        case .hostnameD: "hostname:d"
        case .other(let value): value
        }
    }
}

extension Akamai.PropertyManager.PropertyHostnames {
    public enum AvailableSort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostnameA
        case hostnameD
        case other(String)
    }
}

extension Akamai.PropertyManager.PropertyHostnames {
    public enum CurrentSort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostnameA
        case hostnameD
        case other(String)
    }
}

extension Akamai.PropertyManager.PropertyHostnames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hostnames: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.PropertyHostname]
        @Named("currentItemCount")
        public var currentItemCount: Int64?
        @Named("nextLink")
        public var nextLink: String?
        @Named("previousLink")
        public var previousLink: String?
        @Named("totalItems")
        public var totalItems: Int64?

        public init(items: [Akamai.PropertyManager.PropertyHostname], currentItemCount: Int64? = nil, nextLink: String? = nil, previousLink: String? = nil, totalItems: Int64? = nil) {
            self.items = items
            self.currentItemCount = currentItemCount
            self.nextLink = nextLink
            self.previousLink = previousLink
            self.totalItems = totalItems
        }
    }
}
