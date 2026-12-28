public import Akamai_PropertyManager_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AkamaiPropertyManagerContracts.API.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RulesPatchRequests: RulesPatchRequests.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.CreateHeaders, AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.Create>
            func get(
                bulkPatchId: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.BulkPatch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/bulk/rules-patch-requests"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.Create.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.Create.coder)
            ),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/bulk/rules-patch-requests"
        \.bulkPatchId
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.GetQuery.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("patchPropertyVersions")
        public var patchPropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create.PatchPropertyVersions]

        public init(patchPropertyVersions: [AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create.PatchPropertyVersions]) {
            self.patchPropertyVersions = patchPropertyVersions
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(contractId: String? = nil, groupId: String? = nil, accountSwitchKey: String? = nil) {
            self.contractId = contractId
            self.groupId = groupId
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bulkPatchLink")
        public var bulkPatchLink: String

        public init(bulkPatchLink: String) {
            self.bulkPatchLink = bulkPatchLink
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchPropertyVersions: Hashable, Sendable, JSON.Coded {
        public var patches: [Akamai.PropertyManager.PatchOperation]
        @Named("propertyId")
        public var propertyId: String
        @Named("propertyVersion")
        public var propertyVersion: Int64
        public var etag: String?

        public init(patches: [Akamai.PropertyManager.PatchOperation], propertyId: String, propertyVersion: Int64, etag: String? = nil) {
            self.patches = patches
            self.propertyId = propertyId
            self.propertyVersion = propertyVersion
            self.etag = etag
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
