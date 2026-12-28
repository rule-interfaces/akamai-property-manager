public import Akamai_PropertyManager_Types

extension Akamai.PropertyManager.Path.Hostname {
    public struct AuditHistory: Sendable {
        package let contract: AkamaiPropertyManagerContracts.API
        package let hostname: String
    }
}

extension Akamai.PropertyManager.Path.Hostname {
    public var auditHistory: Akamai.PropertyManager.Path.Hostname.AuditHistory { .init(contract: contract, hostname: hostname) }
}

extension Akamai.PropertyManager.Path.Hostname.AuditHistory {
    public func list(accountSwitchKey: String? = nil) async throws(Akamai.PropertyManager.Failure) -> Akamai.PropertyManager.HostnameHistory {
        try await self.contract.hostnames.auditHistory.list(hostname: self.hostname, AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory.Request.ListQuery(accountSwitchKey: accountSwitchKey))
    }
}
