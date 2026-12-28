public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AkamaiPropertyManagerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            var products: AkamaiPropertyManagerContracts.API.Schemas.Products { get }
            var request: AkamaiPropertyManagerContracts.API.Schemas.Request { get }
        }
    }
}

extension AkamaiPropertyManagerContracts.API.Schemas: HTTP.Interface {}
