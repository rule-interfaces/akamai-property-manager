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
public import JSON
public import JSON_Macros

extension AkamaiPropertyManagerContracts.API.Hostnames {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CertificateChallenges: CertificateChallenges.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request.CreateQuery,
                _ request: AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request.Create
            ) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.CertificateChallenges
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges: HTTP.Interface {}

extension AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "papi/v1/hostnames/certificate-challenges"
        HTTP.Query.form(AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request.CreateQuery.self)
        HTTP.Body.json(AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request.Create.self)
    }
}

extension AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges {
    public enum Request {}
}

extension AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("accountSwitchKey")
        public var accountSwitchKey: String?

        public init(accountSwitchKey: String? = nil) {
            self.accountSwitchKey = accountSwitchKey
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("cnamesFrom")
        public var cnamesFrom: [String]

        public init(cnamesFrom: [String]) {
            self.cnamesFrom = cnamesFrom
        }
    }
}
