public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AkamaiPropertyManagerContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var build: AkamaiPropertyManagerContracts.API.Build { get }
            var bulk: AkamaiPropertyManagerContracts.API.Bulk { get }
            var clientSettings: AkamaiPropertyManagerContracts.API.ClientSettings { get }
            var contracts: AkamaiPropertyManagerContracts.API.Contracts { get }
            var cpcodes: AkamaiPropertyManagerContracts.API.Cpcodes { get }
            var customBehaviors: AkamaiPropertyManagerContracts.API.CustomBehaviors { get }
            var customOverrides: AkamaiPropertyManagerContracts.API.CustomOverrides { get }
            var edgehostnames: AkamaiPropertyManagerContracts.API.Edgehostnames { get }
            var groups: AkamaiPropertyManagerContracts.API.Groups { get }
            var hostnames: AkamaiPropertyManagerContracts.API.Hostnames { get }
            var includes: AkamaiPropertyManagerContracts.API.Includes { get }
            var products: AkamaiPropertyManagerContracts.API.Products { get }
            var properties: AkamaiPropertyManagerContracts.API.Properties { get }
            var ruleFormats: AkamaiPropertyManagerContracts.API.RuleFormats { get }
            var schemas: AkamaiPropertyManagerContracts.API.Schemas { get }
            var search: AkamaiPropertyManagerContracts.API.Search { get }
        }
    }
}

extension AkamaiPropertyManagerContracts.API: HTTP.Interface {}
