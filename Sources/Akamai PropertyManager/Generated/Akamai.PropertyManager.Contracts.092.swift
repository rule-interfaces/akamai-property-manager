public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path {
    public struct Hostname: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let hostname: String
    }
}

extension Akamai.PropertyManager.Path {
    public func hostname(_ hostname: String) -> Akamai.PropertyManager.Path.Hostname { .init(contract: contract, hostname: hostname) }
}
