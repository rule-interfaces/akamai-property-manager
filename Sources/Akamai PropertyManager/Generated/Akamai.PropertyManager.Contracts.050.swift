public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager {
    public struct Path: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API

        public init(_ api: AkamaiPropertyManagerContracts.API) { contract = api }
    }
}
