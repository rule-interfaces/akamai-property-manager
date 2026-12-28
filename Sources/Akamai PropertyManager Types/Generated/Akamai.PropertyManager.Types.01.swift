import Coder_Macros
public import JSON
public import JSON_Macros

extension Akamai.PropertyManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Build: Hashable, Sendable, JSON.Coded {
        @Named("catalogGitInfo")
        public var catalogGitInfo: Akamai.PropertyManager.GitCommit
        @Named("coreGitInfo")
        public var coreGitInfo: Akamai.PropertyManager.GitCommit
        @Named("coreVersion")
        public var coreVersion: String
        @Named("currentCatalogVersion")
        public var currentCatalogVersion: String

        public init(catalogGitInfo: Akamai.PropertyManager.GitCommit, coreGitInfo: Akamai.PropertyManager.GitCommit, coreVersion: String, currentCatalogVersion: String) {
            self.catalogGitInfo = catalogGitInfo
            self.coreGitInfo = coreGitInfo
            self.coreVersion = coreVersion
            self.currentCatalogVersion = currentCatalogVersion
        }
    }
}
