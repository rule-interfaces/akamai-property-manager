public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AkamaiPropertyManagerContracts.API.Includes.ValidationResults {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var versions: AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions { get }
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties: HTTP.Interface {}
