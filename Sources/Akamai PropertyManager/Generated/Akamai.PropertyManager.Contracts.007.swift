public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AkamaiPropertyManagerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var activations: AkamaiPropertyManagerContracts.API.Bulk.Activations { get }
            var propertyVersionCreations: AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations { get }
            var rulesPatchRequests: AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests { get }
            var rulesSearchRequests: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests { get }
            var rulesSearchRequestsSynch: AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch { get }
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Bulk: HTTP.Interface {}
