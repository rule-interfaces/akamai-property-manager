public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AkamaiPropertyManagerContracts.API.Includes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidationResults: ValidationResults.Interface, Sendable {
        public protocol Interface {
            var properties: AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties { get }
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.ValidationResults: HTTP.Interface {}
