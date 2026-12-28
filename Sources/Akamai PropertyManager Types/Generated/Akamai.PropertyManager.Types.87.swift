public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipVerification: Hashable, Sendable, JSON.Coded {
        public var status: String
        @Named("challengeTokenExpiryDate")
        public var challengeTokenExpiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("validationCname")
        public var validationCname: Akamai.PropertyManager.ValidationCNAME?
        @Named("validationHttp")
        public var validationHttp: Akamai.PropertyManager.OwnershipVerification.ValidationHttp?
        @Named("validationTxt")
        public var validationTxt: Akamai.PropertyManager.OwnershipVerification.ValidationTxt?

        public init(
            status: String,
            challengeTokenExpiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validationCname: Akamai.PropertyManager.ValidationCNAME? = nil,
            validationHttp: Akamai.PropertyManager.OwnershipVerification.ValidationHttp? = nil,
            validationTxt: Akamai.PropertyManager.OwnershipVerification.ValidationTxt? = nil
        ) {
            self.status = status
            self.challengeTokenExpiryDate = challengeTokenExpiryDate
            self.validationCname = validationCname
            self.validationHttp = validationHttp
            self.validationTxt = validationTxt
        }
    }
}

extension Akamai.PropertyManager.OwnershipVerification.ValidationHttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileContentMethod: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var url: String?

        public init(body: String? = nil, url: String? = nil) {
            self.body = body
            self.url = url
        }
    }
}

extension Akamai.PropertyManager.OwnershipVerification.ValidationHttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedirectMethod: Hashable, Sendable, JSON.Coded {
        @Named("httpRedirectFrom")
        public var httpRedirectFrom: String?
        @Named("httpRedirectTo")
        public var httpRedirectTo: String?

        public init(httpRedirectFrom: String? = nil, httpRedirectTo: String? = nil) {
            self.httpRedirectFrom = httpRedirectFrom
            self.httpRedirectTo = httpRedirectTo
        }
    }
}

extension Akamai.PropertyManager.OwnershipVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationHttp: Hashable, Sendable, JSON.Coded {
        @Named("fileContentMethod")
        public var fileContentMethod: Akamai.PropertyManager.OwnershipVerification.ValidationHttp.FileContentMethod?
        @Named("redirectMethod")
        public var redirectMethod: Akamai.PropertyManager.OwnershipVerification.ValidationHttp.RedirectMethod?

        public init(
            fileContentMethod: Akamai.PropertyManager.OwnershipVerification.ValidationHttp.FileContentMethod? = nil,
            redirectMethod: Akamai.PropertyManager.OwnershipVerification.ValidationHttp.RedirectMethod? = nil
        ) {
            self.fileContentMethod = fileContentMethod
            self.redirectMethod = redirectMethod
        }
    }
}

extension Akamai.PropertyManager.OwnershipVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationTxt: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        @Named("challengeToken")
        public var challengeToken: String?

        public init(hostname: String? = nil, challengeToken: String? = nil) {
            self.hostname = hostname
            self.challengeToken = challengeToken
        }
    }
}
