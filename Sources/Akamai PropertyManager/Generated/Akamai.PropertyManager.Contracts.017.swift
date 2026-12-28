public import Akamai_PropertyManager_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AkamaiPropertyManagerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hostnames: Hostnames.Interface, Sendable {
        public protocol Interface {
            var certificateChallenges: AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges { get }
            var auditHistory: AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory { get }
            func list(_ query: AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.AccountHostnames
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Hostnames: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Hostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/hostnames"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Hostnames {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Hostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var sort: AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery.Sort?
        public var hostname: String?
        @Named("cnameTo")
        public var cnameTo: String?
        public var network: AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery.Network?
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(
            offset: Int64? = nil,
            limit: Int64? = nil,
            sort: AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery.Sort? = nil,
            hostname: String? = nil,
            cnameTo: String? = nil,
            network: AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery.Network? = nil,
            contractId: String? = nil,
            groupId: String? = nil,
            accountSwitchKey: String? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.sort = sort
            self.hostname = hostname
            self.cnameTo = cnameTo
            self.network = network
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery.Network {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostnameA = "hostname:a"
        case hostnameD = "hostname:d"
    }
}

extension AkamaiPropertyManagerContracts.API.Hostnames.Request.ListQuery {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case production = "PRODUCTION"
        case staging = "STAGING"
    }
}
