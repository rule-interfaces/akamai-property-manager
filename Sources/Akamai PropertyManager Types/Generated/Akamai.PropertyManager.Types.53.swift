import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateChallenge: Hashable, Sendable, JSON.Coded {
        @Named("cnameFrom")
        public var cnameFrom: String
        @Named("validationCname")
        public var validationCname: Akamai.PropertyManager.ValidationCNAME

        public init(cnameFrom: String, validationCname: Akamai.PropertyManager.ValidationCNAME) {
            self.cnameFrom = cnameFrom
            self.validationCname = validationCname
        }
    }
}
