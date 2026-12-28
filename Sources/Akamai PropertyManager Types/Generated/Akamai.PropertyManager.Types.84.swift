public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateStatuses: Hashable, Sendable, JSON.Coded {
        public var production: [Akamai.PropertyManager.CertificateStatus]?
        public var staging: [Akamai.PropertyManager.CertificateStatus]?
        @Named("validationCname")
        public var validationCname: Akamai.PropertyManager.ValidationCNAME?
        public var authorization: Akamai.PropertyManager.CertificateStatuses.Authorization?
        @Named("certExpirationDate")
        public var certExpirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            production: [Akamai.PropertyManager.CertificateStatus]? = nil,
            staging: [Akamai.PropertyManager.CertificateStatus]? = nil,
            validationCname: Akamai.PropertyManager.ValidationCNAME? = nil,
            authorization: Akamai.PropertyManager.CertificateStatuses.Authorization? = nil,
            certExpirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.production = production
            self.staging = staging
            self.validationCname = validationCname
            self.authorization = authorization
            self.certExpirationDate = certExpirationDate
        }
    }
}

extension Akamai.PropertyManager.CertificateStatuses.Authorization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns01: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var result: Akamai.PropertyManager.ChallengeResult?

        public init(value: String? = nil, result: Akamai.PropertyManager.ChallengeResult? = nil) {
            self.value = value
            self.result = result
        }
    }
}

extension Akamai.PropertyManager.CertificateStatuses.Authorization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http01: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var body: String?
        public var result: Akamai.PropertyManager.ChallengeResult?

        public init(url: String? = nil, body: String? = nil, result: Akamai.PropertyManager.ChallengeResult? = nil) {
            self.url = url
            self.body = body
            self.result = result
        }
    }
}

extension Akamai.PropertyManager.CertificateStatuses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authorization: Hashable, Sendable, JSON.Coded {
        public var status: String?
        @Named("validUntil")
        public var validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dns01: Akamai.PropertyManager.CertificateStatuses.Authorization.Dns01?
        public var http01: Akamai.PropertyManager.CertificateStatuses.Authorization.Http01?
        @Named("certDomain")
        public var certDomain: String?

        public init(
            status: String? = nil,
            validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dns01: Akamai.PropertyManager.CertificateStatuses.Authorization.Dns01? = nil,
            http01: Akamai.PropertyManager.CertificateStatuses.Authorization.Http01? = nil,
            certDomain: String? = nil
        ) {
            self.status = status
            self.validUntil = validUntil
            self.dns01 = dns01
            self.http01 = http01
            self.certDomain = certDomain
        }
    }
}
