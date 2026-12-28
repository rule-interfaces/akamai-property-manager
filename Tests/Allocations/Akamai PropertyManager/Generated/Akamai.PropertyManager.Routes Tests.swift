#if (os(macOS) || os(Linux)) && !DEBUG
    import Akamai_PropertyManager
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AkamaiPropertyManagerContracts.API.Build.Get.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Build.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Bulk.Activations.Create.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Bulk.Activations.Create.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Bulk.Activations.Get.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Bulk.Activations.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Create.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Create.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Get.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations.Get.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Create.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Create.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Get.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests.Get.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Create.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Create.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Get.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests.Get.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Create.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch.Create.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.ClientSettings.Get.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.ClientSettings.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.ClientSettings.Replace.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.ClientSettings.Replace.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Contracts.List.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Contracts.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Cpcodes.List.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Cpcodes.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Cpcodes.Create.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Cpcodes.Create.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Cpcodes.Get.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Cpcodes.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.CustomBehaviors.List.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.CustomBehaviors.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.CustomBehaviors.Get.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.CustomBehaviors.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.CustomOverrides.List.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.CustomOverrides.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.CustomOverrides.Get.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.CustomOverrides.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Edgehostnames.List.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Edgehostnames.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Edgehostnames.Create.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Edgehostnames.Create.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Edgehostnames.Get.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Edgehostnames.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Groups.List.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Groups.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Create.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges.Create.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory.List.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Hostnames.List.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Hostnames.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions.Get.route", expected: 5) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions.Get.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Activations.List.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Activations.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Activations.Create.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Activations.Create.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Activations.Get.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Activations.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Activations.Delete.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Activations.Delete.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Parents.List.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Parents.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.Latest.Get.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.Latest.Get.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableBehaviors.List.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableBehaviors.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableCriteria.List.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableCriteria.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Get.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Get.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Replace.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Replace.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Update.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Update.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Head.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.Rules.Head.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.List.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.Create.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.Create.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Versions.Get.route", expected: 4) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Versions.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.List.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Create.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Create.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Get.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Includes.Delete.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Includes.Delete.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Products.MappingUseCases.List.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Products.MappingUseCases.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Products.List.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Products.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Activations.List.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Activations.List.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Activations.Create.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Activations.Create.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Activations.Get.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Activations.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Activations.Delete.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Activations.Delete.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.List.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Get.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Get.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Delete.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.HostnameActivations.Delete.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff.List.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Hostnames.List.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Hostnames.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Hostnames.Update.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Hostnames.Update.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Get.route", expected: 3) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Latest.Get.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors.List.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableCriteria.List.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableCriteria.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.List.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Replace.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Replace.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Update.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames.Update.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Includes.List.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Includes.List.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Get.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Get.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Replace.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Replace.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Update.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Update.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Head.route", expected: 4) {
                Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Rules.Head.route)
            }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.List.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Create.route", expected: 3) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Create.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Versions.Get.route", expected: 4) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Versions.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.List.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Create.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Create.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Get.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Properties.Delete.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Properties.Delete.route) }
            Self.record("AkamaiPropertyManagerContracts.API.RuleFormats.List.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.RuleFormats.List.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Schemas.Products.Get.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Schemas.Products.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Schemas.Request.Get.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Schemas.Request.Get.route) }
            Self.record("AkamaiPropertyManagerContracts.API.Search.FindByValue.Find.route", expected: 2) { Benchmark.consume(AkamaiPropertyManagerContracts.API.Search.FindByValue.Find.route) }
        }
    }
#endif
