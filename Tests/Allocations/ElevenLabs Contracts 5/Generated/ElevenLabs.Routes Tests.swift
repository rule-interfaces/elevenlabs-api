#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ElevenLabs_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElevenLabsContracts5.V1.Flows.Video.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Video.List.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Video.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Video.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Video.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Video.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Image.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Image.List.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Image.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Image.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Image.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Image.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.TextToSpeech.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.TextToSpeech.List.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.TextToSpeech.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.TextToSpeech.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.TextToSpeech.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.TextToSpeech.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Templates.Runs.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Templates.Runs.List.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Templates.Runs.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Templates.Runs.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Templates.Runs.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Templates.Runs.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Templates.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Templates.List.route) }
            Self.record("ElevenLabsContracts5.V1.Flows.Templates.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Flows.Templates.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Assets.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Assets.List.route) }
            Self.record("ElevenLabsContracts5.V1.Assets.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Assets.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Assets.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Assets.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Assets.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Assets.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Services.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Services.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Services.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Services.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Services.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Services.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Services.Replace.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Services.Replace.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Services.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Services.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Services.ConfirmUpdate.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Services.ConfirmUpdate.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Assets.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Assets.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Assets.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Assets.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Assets.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Assets.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Assets.Replace.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Assets.Replace.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Assets.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Assets.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Products.Stock.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Products.Stock.Update.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Products.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Products.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Products.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Products.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Products.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Products.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Products.Replace.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Products.Replace.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Products.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Products.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Staff.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Staff.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Staff.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Staff.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Staff.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Staff.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Staff.Replace.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Staff.Replace.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Staff.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Staff.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Create.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Replace.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Replace.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Delete.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Delete.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.List.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.List.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Create.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Replace.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Replace.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Delete.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Delete.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Create.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Replace.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Replace.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Delete.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Delete.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.List.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.List.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Update.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Activate.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Activate.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.PronunciationRules.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.PronunciationRules.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.PronunciationRules.Replace.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.PronunciationRules.Replace.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.List.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.List.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Create.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Update.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Update.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Delete.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Delete.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Holidays.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Holidays.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Holidays.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Holidays.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Holidays.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Holidays.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Holidays.Replace.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Holidays.Replace.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Holidays.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Holidays.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Locations.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Locations.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Locations.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Locations.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Locations.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Locations.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Locations.Replace.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Locations.Replace.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Locations.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Locations.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.AgentInfo.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.AgentInfo.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.AgentInfo.Replace.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.AgentInfo.Replace.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.KnowledgeSources.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.KnowledgeSources.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.KnowledgeSources.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.KnowledgeSources.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.KnowledgeSources.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.KnowledgeSources.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.KnowledgeSources.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.KnowledgeSources.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.List.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.List.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Get.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Get.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.List.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.List.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Get.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Get.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Members.Delete.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Members.Delete.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Get.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Get.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Restore.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Restore.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.CancelDowngrade.Create.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.CancelDowngrade.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Update.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Update.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Delete.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Delete.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Update.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.CompleteOnboarding.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.CompleteOnboarding.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.TierLadder.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.TierLadder.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Replace.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Replace.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Create.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Replace.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Replace.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.List.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.List.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Get.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Get.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.Billing.Upcoming.List.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.Billing.Upcoming.List.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.List.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.List.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Create.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Create.route)
            }
            Self.record("ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Team.Members.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Team.Members.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Team.Members.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Team.Members.Update.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Team.Members.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Team.Members.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Team.Invites.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Team.Invites.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Team.Invites.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Team.Invites.Create.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Team.Invites.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Team.Invites.Delete.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Conversations.Recording.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Conversations.Recording.Get.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Conversations.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Conversations.List.route) }
            Self.record("ElevenLabsContracts5.V1.Reception.Conversations.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts5.V1.Reception.Conversations.Get.route) }
        }
    }
#endif
