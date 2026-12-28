public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AkamaiPropertyManagerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var findByValue: AkamaiPropertyManagerContracts.API.Search.FindByValue { get }
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Search: HTTP.Interface {}
