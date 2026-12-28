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

extension AkamaiPropertyManagerContracts.API.Properties.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func get(
                propertyId: String,
                propertyVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery
            ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.GetHeaders, Akamai.PropertyManager.PropertyRules>
            func replace(
                propertyId: String,
                propertyVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceQuery,
                _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceHeaders,
                _ request: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.Replace
            ) async throws(Akamai.PropertyManager.Failure)
                -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.ReplaceHeaders, Akamai.PropertyManager.PropertyRules>
            func update(
                propertyId: String,
                propertyVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateQuery,
                _ headers: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateHeaders,
                _ request: [Akamai.PropertyManager.PatchOperation]
            ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.UpdateHeaders, Akamai.PropertyManager.PropertyRules>
            func head(
                propertyId: String,
                propertyVersion: Int64,
                _ query: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery
            ) async throws(Akamai.PropertyManager.Failure) -> HTTP.Reply.Message<AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.HeadHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "papi/v1/properties"
        \.propertyId
        "versions"
        \.propertyVersion
        "rules"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.GetHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.PropertyRules.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.GetHeaders.self), HTTP.Reply.JSON(Akamai.PropertyManager.PropertyRules.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "papi/v1/properties"
        \.propertyId
        "versions"
        \.propertyVersion
        "rules"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceQuery.self)
        HTTP.Header.record(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceHeaders.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.PropertyRules.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Akamai.PropertyManager.PropertyRules.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "papi/v1/properties"
        \.propertyId
        "versions"
        \.propertyVersion
        "rules"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateQuery.self)
        HTTP.Header.record(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateHeaders.self)
        HTTP.Body.json([Akamai.PropertyManager.PatchOperation].self, type: "application", subtype: "json-patch+json")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Akamai.PropertyManager.PropertyRules.Codec>
            >,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Akamai.PropertyManager.PropertyRules.coder)),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Head: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "papi/v1/properties"
        \.propertyId
        "versions"
        \.propertyVersion
        "rules"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.HeadHeaders>, HTTP.Reply.Nothing>,
            Akamai.PropertyManager.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.HeadHeaders.self), HTTP.Reply.Nothing()),
            or: Akamai.PropertyManager.Failure.refusal
        )
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("validateRules")
        public var validateRules: Bool?
        @Named("validateMode")
        public var validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery.ValidateMode?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(
            contractId: String? = nil,
            groupId: String? = nil,
            validateRules: Bool? = nil,
            validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery.ValidateMode? = nil,
            accountSwitchKey: String? = nil
        ) {
            self.contractId = contractId
            self.groupId = groupId
            self.validateRules = validateRules
            self.validateMode = validateMode
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("validateRules")
        public var validateRules: Bool?
        @Named("validateMode")
        public var validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceQuery.ValidateMode?
        @Named("dryRun")
        public var dryRun: Bool?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(
            contractId: String? = nil,
            groupId: String? = nil,
            validateRules: Bool? = nil,
            validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceQuery.ValidateMode? = nil,
            dryRun: Bool? = nil,
            accountSwitchKey: String? = nil
        ) {
            self.contractId = contractId
            self.groupId = groupId
            self.validateRules = validateRules
            self.validateMode = validateMode
            self.dryRun = dryRun
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: Akamai.PropertyManager.Rule
        public var comments: String?

        public init(rules: Akamai.PropertyManager.Rule, comments: String? = nil) {
            self.rules = rules
            self.comments = comments
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("validateRules")
        public var validateRules: Bool?
        @Named("validateMode")
        public var validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateQuery.ValidateMode?
        @Named("dryRun")
        public var dryRun: Bool?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(
            contractId: String? = nil,
            groupId: String? = nil,
            validateRules: Bool? = nil,
            validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateQuery.ValidateMode? = nil,
            dryRun: Bool? = nil,
            accountSwitchKey: String? = nil
        ) {
            self.contractId = contractId
            self.groupId = groupId
            self.validateRules = validateRules
            self.validateMode = validateMode
            self.dryRun = dryRun
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        @Named("contractId")
        public var contractId: String?
        @Named("groupId")
        public var groupId: String?
        @Named("validateRules")
        public var validateRules: Bool?
        @Named("validateMode")
        public var validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery.ValidateMode?
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(
            contractId: String? = nil,
            groupId: String? = nil,
            validateRules: Bool? = nil,
            validateMode: AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery.ValidateMode? = nil,
            accountSwitchKey: String? = nil
        ) {
            self.contractId = contractId
            self.groupId = groupId
            self.validateRules = validateRules
            self.validateMode = validateMode
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules {
    public enum Reply {}
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xLimitClientipPerPropertyLimit: String?
        public var xLimitClientipPerPropertyRemaining: String?
        public var xLimitElementsPerPropertyLimit: String?
        public var xLimitElementsPerPropertyRemaining: String?
        public var xLimitMaxClientipPerMatchLimit: String?
        public var xLimitMaxClientipPerMatchRemaining: String?
        public var xLimitMaxNestedRulesLimit: String?
        public var xLimitMaxNestedRulesRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitClientipPerPropertyLimit: String? = nil,
            xLimitClientipPerPropertyRemaining: String? = nil,
            xLimitElementsPerPropertyLimit: String? = nil,
            xLimitElementsPerPropertyRemaining: String? = nil,
            xLimitMaxClientipPerMatchLimit: String? = nil,
            xLimitMaxClientipPerMatchRemaining: String? = nil,
            xLimitMaxNestedRulesLimit: String? = nil,
            xLimitMaxNestedRulesRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitClientipPerPropertyLimit = xLimitClientipPerPropertyLimit
            self.xLimitClientipPerPropertyRemaining = xLimitClientipPerPropertyRemaining
            self.xLimitElementsPerPropertyLimit = xLimitElementsPerPropertyLimit
            self.xLimitElementsPerPropertyRemaining = xLimitElementsPerPropertyRemaining
            self.xLimitMaxClientipPerMatchLimit = xLimitMaxClientipPerMatchLimit
            self.xLimitMaxClientipPerMatchRemaining = xLimitMaxClientipPerMatchRemaining
            self.xLimitMaxNestedRulesLimit = xLimitMaxNestedRulesLimit
            self.xLimitMaxNestedRulesRemaining = xLimitMaxNestedRulesRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xLimitClientipPerPropertyLimit: String?
        public var xLimitClientipPerPropertyRemaining: String?
        public var xLimitElementsPerPropertyLimit: String?
        public var xLimitElementsPerPropertyRemaining: String?
        public var xLimitMaxClientipPerMatchLimit: String?
        public var xLimitMaxClientipPerMatchRemaining: String?
        public var xLimitMaxNestedRulesLimit: String?
        public var xLimitMaxNestedRulesRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitClientipPerPropertyLimit: String? = nil,
            xLimitClientipPerPropertyRemaining: String? = nil,
            xLimitElementsPerPropertyLimit: String? = nil,
            xLimitElementsPerPropertyRemaining: String? = nil,
            xLimitMaxClientipPerMatchLimit: String? = nil,
            xLimitMaxClientipPerMatchRemaining: String? = nil,
            xLimitMaxNestedRulesLimit: String? = nil,
            xLimitMaxNestedRulesRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitClientipPerPropertyLimit = xLimitClientipPerPropertyLimit
            self.xLimitClientipPerPropertyRemaining = xLimitClientipPerPropertyRemaining
            self.xLimitElementsPerPropertyLimit = xLimitElementsPerPropertyLimit
            self.xLimitElementsPerPropertyRemaining = xLimitElementsPerPropertyRemaining
            self.xLimitMaxClientipPerMatchLimit = xLimitMaxClientipPerMatchLimit
            self.xLimitMaxClientipPerMatchRemaining = xLimitMaxClientipPerMatchRemaining
            self.xLimitMaxNestedRulesLimit = xLimitMaxNestedRulesLimit
            self.xLimitMaxNestedRulesRemaining = xLimitMaxNestedRulesRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xLimitClientipPerPropertyLimit: String?
        public var xLimitClientipPerPropertyRemaining: String?
        public var xLimitElementsPerPropertyLimit: String?
        public var xLimitElementsPerPropertyRemaining: String?
        public var xLimitMaxClientipPerMatchLimit: String?
        public var xLimitMaxClientipPerMatchRemaining: String?
        public var xLimitMaxNestedRulesLimit: String?
        public var xLimitMaxNestedRulesRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitClientipPerPropertyLimit: String? = nil,
            xLimitClientipPerPropertyRemaining: String? = nil,
            xLimitElementsPerPropertyLimit: String? = nil,
            xLimitElementsPerPropertyRemaining: String? = nil,
            xLimitMaxClientipPerMatchLimit: String? = nil,
            xLimitMaxClientipPerMatchRemaining: String? = nil,
            xLimitMaxNestedRulesLimit: String? = nil,
            xLimitMaxNestedRulesRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitClientipPerPropertyLimit = xLimitClientipPerPropertyLimit
            self.xLimitClientipPerPropertyRemaining = xLimitClientipPerPropertyRemaining
            self.xLimitElementsPerPropertyLimit = xLimitElementsPerPropertyLimit
            self.xLimitElementsPerPropertyRemaining = xLimitElementsPerPropertyRemaining
            self.xLimitMaxClientipPerMatchLimit = xLimitMaxClientipPerMatchLimit
            self.xLimitMaxClientipPerMatchRemaining = xLimitMaxClientipPerMatchRemaining
            self.xLimitMaxNestedRulesLimit = xLimitMaxNestedRulesLimit
            self.xLimitMaxNestedRulesRemaining = xLimitMaxNestedRulesRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply {
    public struct HeadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery.ValidateMode {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.GetQuery {
    public enum ValidateMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case fast
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.GetHeaders {
    public static var names: [String] {
        [
            "ETag",
            "X-Limit-Clientip-Per-Property-Limit",
            "X-Limit-Clientip-Per-Property-Remaining",
            "X-Limit-Elements-Per-Property-Limit",
            "X-Limit-Elements-Per-Property-Remaining",
            "X-Limit-Max-Clientip-Per-Match-Limit",
            "X-Limit-Max-Clientip-Per-Match-Remaining",
            "X-Limit-Max-Nested-Rules-Limit",
            "X-Limit-Max-Nested-Rules-Remaining",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            eTag: values.eTag,
            xLimitClientipPerPropertyLimit: values.xLimitClientipPerPropertyLimit,
            xLimitClientipPerPropertyRemaining: values.xLimitClientipPerPropertyRemaining,
            xLimitElementsPerPropertyLimit: values.xLimitElementsPerPropertyLimit,
            xLimitElementsPerPropertyRemaining: values.xLimitElementsPerPropertyRemaining,
            xLimitMaxClientipPerMatchLimit: values.xLimitMaxClientipPerMatchLimit,
            xLimitMaxClientipPerMatchRemaining: values.xLimitMaxClientipPerMatchRemaining,
            xLimitMaxNestedRulesLimit: values.xLimitMaxNestedRulesLimit,
            xLimitMaxNestedRulesRemaining: values.xLimitMaxNestedRulesRemaining
        )
    }

    public var values: Values {
        .init(
            eTag: eTag,
            xLimitClientipPerPropertyLimit: xLimitClientipPerPropertyLimit,
            xLimitClientipPerPropertyRemaining: xLimitClientipPerPropertyRemaining,
            xLimitElementsPerPropertyLimit: xLimitElementsPerPropertyLimit,
            xLimitElementsPerPropertyRemaining: xLimitElementsPerPropertyRemaining,
            xLimitMaxClientipPerMatchLimit: xLimitMaxClientipPerMatchLimit,
            xLimitMaxClientipPerMatchRemaining: xLimitMaxClientipPerMatchRemaining,
            xLimitMaxNestedRulesLimit: xLimitMaxNestedRulesLimit,
            xLimitMaxNestedRulesRemaining: xLimitMaxNestedRulesRemaining
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Limit-Clientip-Per-Property-Limit")
        public var xLimitClientipPerPropertyLimit: String?
        @Named("X-Limit-Clientip-Per-Property-Remaining")
        public var xLimitClientipPerPropertyRemaining: String?
        @Named("X-Limit-Elements-Per-Property-Limit")
        public var xLimitElementsPerPropertyLimit: String?
        @Named("X-Limit-Elements-Per-Property-Remaining")
        public var xLimitElementsPerPropertyRemaining: String?
        @Named("X-Limit-Max-Clientip-Per-Match-Limit")
        public var xLimitMaxClientipPerMatchLimit: String?
        @Named("X-Limit-Max-Clientip-Per-Match-Remaining")
        public var xLimitMaxClientipPerMatchRemaining: String?
        @Named("X-Limit-Max-Nested-Rules-Limit")
        public var xLimitMaxNestedRulesLimit: String?
        @Named("X-Limit-Max-Nested-Rules-Remaining")
        public var xLimitMaxNestedRulesRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitClientipPerPropertyLimit: String? = nil,
            xLimitClientipPerPropertyRemaining: String? = nil,
            xLimitElementsPerPropertyLimit: String? = nil,
            xLimitElementsPerPropertyRemaining: String? = nil,
            xLimitMaxClientipPerMatchLimit: String? = nil,
            xLimitMaxClientipPerMatchRemaining: String? = nil,
            xLimitMaxNestedRulesLimit: String? = nil,
            xLimitMaxNestedRulesRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitClientipPerPropertyLimit = xLimitClientipPerPropertyLimit
            self.xLimitClientipPerPropertyRemaining = xLimitClientipPerPropertyRemaining
            self.xLimitElementsPerPropertyLimit = xLimitElementsPerPropertyLimit
            self.xLimitElementsPerPropertyRemaining = xLimitElementsPerPropertyRemaining
            self.xLimitMaxClientipPerMatchLimit = xLimitMaxClientipPerMatchLimit
            self.xLimitMaxClientipPerMatchRemaining = xLimitMaxClientipPerMatchRemaining
            self.xLimitMaxNestedRulesLimit = xLimitMaxNestedRulesLimit
            self.xLimitMaxNestedRulesRemaining = xLimitMaxNestedRulesRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceQuery.ValidateMode {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceQuery {
    public enum ValidateMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case fast
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.ReplaceHeaders {
    public static var names: [String] {
        [
            "ETag",
            "X-Limit-Clientip-Per-Property-Limit",
            "X-Limit-Clientip-Per-Property-Remaining",
            "X-Limit-Elements-Per-Property-Limit",
            "X-Limit-Elements-Per-Property-Remaining",
            "X-Limit-Max-Clientip-Per-Match-Limit",
            "X-Limit-Max-Clientip-Per-Match-Remaining",
            "X-Limit-Max-Nested-Rules-Limit",
            "X-Limit-Max-Nested-Rules-Remaining",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            eTag: values.eTag,
            xLimitClientipPerPropertyLimit: values.xLimitClientipPerPropertyLimit,
            xLimitClientipPerPropertyRemaining: values.xLimitClientipPerPropertyRemaining,
            xLimitElementsPerPropertyLimit: values.xLimitElementsPerPropertyLimit,
            xLimitElementsPerPropertyRemaining: values.xLimitElementsPerPropertyRemaining,
            xLimitMaxClientipPerMatchLimit: values.xLimitMaxClientipPerMatchLimit,
            xLimitMaxClientipPerMatchRemaining: values.xLimitMaxClientipPerMatchRemaining,
            xLimitMaxNestedRulesLimit: values.xLimitMaxNestedRulesLimit,
            xLimitMaxNestedRulesRemaining: values.xLimitMaxNestedRulesRemaining
        )
    }

    public var values: Values {
        .init(
            eTag: eTag,
            xLimitClientipPerPropertyLimit: xLimitClientipPerPropertyLimit,
            xLimitClientipPerPropertyRemaining: xLimitClientipPerPropertyRemaining,
            xLimitElementsPerPropertyLimit: xLimitElementsPerPropertyLimit,
            xLimitElementsPerPropertyRemaining: xLimitElementsPerPropertyRemaining,
            xLimitMaxClientipPerMatchLimit: xLimitMaxClientipPerMatchLimit,
            xLimitMaxClientipPerMatchRemaining: xLimitMaxClientipPerMatchRemaining,
            xLimitMaxNestedRulesLimit: xLimitMaxNestedRulesLimit,
            xLimitMaxNestedRulesRemaining: xLimitMaxNestedRulesRemaining
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Limit-Clientip-Per-Property-Limit")
        public var xLimitClientipPerPropertyLimit: String?
        @Named("X-Limit-Clientip-Per-Property-Remaining")
        public var xLimitClientipPerPropertyRemaining: String?
        @Named("X-Limit-Elements-Per-Property-Limit")
        public var xLimitElementsPerPropertyLimit: String?
        @Named("X-Limit-Elements-Per-Property-Remaining")
        public var xLimitElementsPerPropertyRemaining: String?
        @Named("X-Limit-Max-Clientip-Per-Match-Limit")
        public var xLimitMaxClientipPerMatchLimit: String?
        @Named("X-Limit-Max-Clientip-Per-Match-Remaining")
        public var xLimitMaxClientipPerMatchRemaining: String?
        @Named("X-Limit-Max-Nested-Rules-Limit")
        public var xLimitMaxNestedRulesLimit: String?
        @Named("X-Limit-Max-Nested-Rules-Remaining")
        public var xLimitMaxNestedRulesRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitClientipPerPropertyLimit: String? = nil,
            xLimitClientipPerPropertyRemaining: String? = nil,
            xLimitElementsPerPropertyLimit: String? = nil,
            xLimitElementsPerPropertyRemaining: String? = nil,
            xLimitMaxClientipPerMatchLimit: String? = nil,
            xLimitMaxClientipPerMatchRemaining: String? = nil,
            xLimitMaxNestedRulesLimit: String? = nil,
            xLimitMaxNestedRulesRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitClientipPerPropertyLimit = xLimitClientipPerPropertyLimit
            self.xLimitClientipPerPropertyRemaining = xLimitClientipPerPropertyRemaining
            self.xLimitElementsPerPropertyLimit = xLimitElementsPerPropertyLimit
            self.xLimitElementsPerPropertyRemaining = xLimitElementsPerPropertyRemaining
            self.xLimitMaxClientipPerMatchLimit = xLimitMaxClientipPerMatchLimit
            self.xLimitMaxClientipPerMatchRemaining = xLimitMaxClientipPerMatchRemaining
            self.xLimitMaxNestedRulesLimit = xLimitMaxNestedRulesLimit
            self.xLimitMaxNestedRulesRemaining = xLimitMaxNestedRulesRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateQuery.ValidateMode {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateQuery {
    public enum ValidateMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case fast
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String

        public init(ifMatch: String) {
            self.ifMatch = ifMatch
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.UpdateHeaders {
    public static var names: [String] {
        [
            "ETag",
            "X-Limit-Clientip-Per-Property-Limit",
            "X-Limit-Clientip-Per-Property-Remaining",
            "X-Limit-Elements-Per-Property-Limit",
            "X-Limit-Elements-Per-Property-Remaining",
            "X-Limit-Max-Clientip-Per-Match-Limit",
            "X-Limit-Max-Clientip-Per-Match-Remaining",
            "X-Limit-Max-Nested-Rules-Limit",
            "X-Limit-Max-Nested-Rules-Remaining",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            eTag: values.eTag,
            xLimitClientipPerPropertyLimit: values.xLimitClientipPerPropertyLimit,
            xLimitClientipPerPropertyRemaining: values.xLimitClientipPerPropertyRemaining,
            xLimitElementsPerPropertyLimit: values.xLimitElementsPerPropertyLimit,
            xLimitElementsPerPropertyRemaining: values.xLimitElementsPerPropertyRemaining,
            xLimitMaxClientipPerMatchLimit: values.xLimitMaxClientipPerMatchLimit,
            xLimitMaxClientipPerMatchRemaining: values.xLimitMaxClientipPerMatchRemaining,
            xLimitMaxNestedRulesLimit: values.xLimitMaxNestedRulesLimit,
            xLimitMaxNestedRulesRemaining: values.xLimitMaxNestedRulesRemaining
        )
    }

    public var values: Values {
        .init(
            eTag: eTag,
            xLimitClientipPerPropertyLimit: xLimitClientipPerPropertyLimit,
            xLimitClientipPerPropertyRemaining: xLimitClientipPerPropertyRemaining,
            xLimitElementsPerPropertyLimit: xLimitElementsPerPropertyLimit,
            xLimitElementsPerPropertyRemaining: xLimitElementsPerPropertyRemaining,
            xLimitMaxClientipPerMatchLimit: xLimitMaxClientipPerMatchLimit,
            xLimitMaxClientipPerMatchRemaining: xLimitMaxClientipPerMatchRemaining,
            xLimitMaxNestedRulesLimit: xLimitMaxNestedRulesLimit,
            xLimitMaxNestedRulesRemaining: xLimitMaxNestedRulesRemaining
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Limit-Clientip-Per-Property-Limit")
        public var xLimitClientipPerPropertyLimit: String?
        @Named("X-Limit-Clientip-Per-Property-Remaining")
        public var xLimitClientipPerPropertyRemaining: String?
        @Named("X-Limit-Elements-Per-Property-Limit")
        public var xLimitElementsPerPropertyLimit: String?
        @Named("X-Limit-Elements-Per-Property-Remaining")
        public var xLimitElementsPerPropertyRemaining: String?
        @Named("X-Limit-Max-Clientip-Per-Match-Limit")
        public var xLimitMaxClientipPerMatchLimit: String?
        @Named("X-Limit-Max-Clientip-Per-Match-Remaining")
        public var xLimitMaxClientipPerMatchRemaining: String?
        @Named("X-Limit-Max-Nested-Rules-Limit")
        public var xLimitMaxNestedRulesLimit: String?
        @Named("X-Limit-Max-Nested-Rules-Remaining")
        public var xLimitMaxNestedRulesRemaining: String?

        public init(
            eTag: String? = nil,
            xLimitClientipPerPropertyLimit: String? = nil,
            xLimitClientipPerPropertyRemaining: String? = nil,
            xLimitElementsPerPropertyLimit: String? = nil,
            xLimitElementsPerPropertyRemaining: String? = nil,
            xLimitMaxClientipPerMatchLimit: String? = nil,
            xLimitMaxClientipPerMatchRemaining: String? = nil,
            xLimitMaxNestedRulesLimit: String? = nil,
            xLimitMaxNestedRulesRemaining: String? = nil
        ) {
            self.eTag = eTag
            self.xLimitClientipPerPropertyLimit = xLimitClientipPerPropertyLimit
            self.xLimitClientipPerPropertyRemaining = xLimitClientipPerPropertyRemaining
            self.xLimitElementsPerPropertyLimit = xLimitElementsPerPropertyLimit
            self.xLimitElementsPerPropertyRemaining = xLimitElementsPerPropertyRemaining
            self.xLimitMaxClientipPerMatchLimit = xLimitMaxClientipPerMatchLimit
            self.xLimitMaxClientipPerMatchRemaining = xLimitMaxClientipPerMatchRemaining
            self.xLimitMaxNestedRulesLimit = xLimitMaxNestedRulesLimit
            self.xLimitMaxNestedRulesRemaining = xLimitMaxNestedRulesRemaining
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery.ValidateMode {
    public var description: String { rawValue }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Request.HeadQuery {
    public enum ValidateMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case fast
    }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.HeadHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Reply.HeadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}
