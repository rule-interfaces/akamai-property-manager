import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHostnames: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var hostnames: Akamai.PropertyManager.AccountHostnames.Hostnames
        @Named("availableSort")
        public var availableSort: [Akamai.PropertyManager.AccountHostnames.AvailableSort]?
        @Named("currentSort")
        public var currentSort: Akamai.PropertyManager.AccountHostnames.CurrentSort?
        @Named("defaultSort")
        public var defaultSort: String?

        public init(
            accountId: String,
            hostnames: Akamai.PropertyManager.AccountHostnames.Hostnames,
            availableSort: [Akamai.PropertyManager.AccountHostnames.AvailableSort]? = nil,
            currentSort: Akamai.PropertyManager.AccountHostnames.CurrentSort? = nil,
            defaultSort: String? = nil
        ) {
            self.accountId = accountId
            self.hostnames = hostnames
            self.availableSort = availableSort
            self.currentSort = currentSort
            self.defaultSort = defaultSort
        }
    }
}

extension Akamai.PropertyManager.AccountHostnames.AvailableSort {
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

extension Akamai.PropertyManager.AccountHostnames.CurrentSort {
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

extension Akamai.PropertyManager.AccountHostnames {
    public enum AvailableSort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostnameA
        case hostnameD
        case other(String)
    }
}

extension Akamai.PropertyManager.AccountHostnames {
    public enum CurrentSort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostnameA
        case hostnameD
        case other(String)
    }
}

extension Akamai.PropertyManager.AccountHostnames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hostnames: Hashable, Sendable, JSON.Coded {
        public var items: [Akamai.PropertyManager.AccountHostname]
        @Named("currentItemCount")
        public var currentItemCount: Int64?
        @Named("nextLink")
        public var nextLink: String?
        @Named("previousLink")
        public var previousLink: String?
        @Named("totalItems")
        public var totalItems: Int64?

        public init(items: [Akamai.PropertyManager.AccountHostname], currentItemCount: Int64? = nil, nextLink: String? = nil, previousLink: String? = nil, totalItems: Int64? = nil) {
            self.items = items
            self.currentItemCount = currentItemCount
            self.nextLink = nextLink
            self.previousLink = previousLink
            self.totalItems = totalItems
        }
    }
}
