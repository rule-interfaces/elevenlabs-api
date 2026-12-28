#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ElevenLabs_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElevenLabsContracts4.V1.Lipsync.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Lipsync.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Lipsync.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Lipsync.Get.route) }
            Self.record("ElevenLabsContracts4.V1.Lipsync.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Lipsync.Delete.route) }
            Self.record("ElevenLabsContracts4.V1.Models.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Models.List.route) }
            Self.record("ElevenLabsContracts4.V1.ContentProvenance.Watermark.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.ContentProvenance.Watermark.Create.route) }
            Self.record("ElevenLabsContracts4.V1.SimilarVoices.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SimilarVoices.Create.route) }
            Self.record("ElevenLabsContracts4.V1.SharedVoices.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SharedVoices.List.route) }
            Self.record("ElevenLabsContracts4.V1.Usage.CharacterStats.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Usage.CharacterStats.Get.route) }
            Self.record("ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Create.route)
            }
            Self.record("ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Create.route)
            }
            Self.record("ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Get.route)
            }
            Self.record("ElevenLabsContracts4.V1.PronunciationDictionaries.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.PronunciationDictionaries.Get.route) }
            Self.record("ElevenLabsContracts4.V1.PronunciationDictionaries.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.PronunciationDictionaries.Update.route) }
            Self.record("ElevenLabsContracts4.V1.PronunciationDictionaries.SetRules.route", expected: 4) { Benchmark.consume(ElevenLabsContracts4.V1.PronunciationDictionaries.SetRules.route) }
            Self.record("ElevenLabsContracts4.V1.PronunciationDictionaries.AddRules.route", expected: 4) { Benchmark.consume(ElevenLabsContracts4.V1.PronunciationDictionaries.AddRules.route) }
            Self.record("ElevenLabsContracts4.V1.PronunciationDictionaries.RemoveRules.route", expected: 4) { Benchmark.consume(ElevenLabsContracts4.V1.PronunciationDictionaries.RemoveRules.route) }
            Self.record("ElevenLabsContracts4.V1.PronunciationDictionaries.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.PronunciationDictionaries.List.route) }
            Self.record("ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Create.route)
            }
            Self.record("ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.List.route", expected: 4) { Benchmark.consume(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.List.route) }
            Self.record("ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Create.route", expected: 4) { Benchmark.consume(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Create.route) }
            Self.record("ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Update.route", expected: 4) { Benchmark.consume(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Update.route) }
            Self.record("ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Delete.route", expected: 4) { Benchmark.consume(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Delete.route) }
            Self.record("ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Disable.route", expected: 5) { Benchmark.consume(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Disable.route) }
            Self.record("ElevenLabsContracts4.V1.ServiceAccounts.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.ServiceAccounts.List.route) }
            Self.record("ElevenLabsContracts4.V1.ServiceAccounts.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.ServiceAccounts.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.AuditLogs.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.AuditLogs.List.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.AuthConnections.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.AuthConnections.List.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.AuthConnections.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.AuthConnections.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.AuthConnections.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.AuthConnections.Update.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.AuthConnections.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.AuthConnections.Delete.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Groups.Search.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Groups.Search.List.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Replace.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Replace.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Create.route)
            }
            Self.record("ElevenLabsContracts4.V1.Workspace.Groups.Members.Run.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Groups.Members.Run.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Groups.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Groups.List.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Invites.Add.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Invites.Add.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Invites.AddBulk.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Invites.AddBulk.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Invites.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Invites.Delete.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Get.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Replace.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Replace.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Members.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Members.List.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Members.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Members.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Resources.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Resources.Get.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Resources.Share.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Resources.Share.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Resources.Unshare.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Resources.Unshare.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Webhooks.Deliveries.Redeliver.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Webhooks.Deliveries.Redeliver.route)
            }
            Self.record("ElevenLabsContracts4.V1.Workspace.Webhooks.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Webhooks.List.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Webhooks.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Webhooks.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Webhooks.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Webhooks.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElevenLabsContracts4.V1.Workspace.Webhooks.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Webhooks.Delete.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Webhooks.Test.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Webhooks.Test.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Create.route)
            }
            Self.record("ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Create.route) }
            Self.record("ElevenLabsContracts4.V1.SpeechToText.Transcripts.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SpeechToText.Transcripts.Get.route) }
            Self.record("ElevenLabsContracts4.V1.SpeechToText.Transcripts.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SpeechToText.Transcripts.Delete.route) }
            Self.record("ElevenLabsContracts4.V1.SpeechToText.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SpeechToText.Create.route) }
            Self.record("ElevenLabsContracts4.V1.SingleUseToken.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.SingleUseToken.Create.route) }
            Self.record("ElevenLabsContracts4.V1.ForcedAlignment.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.ForcedAlignment.Create.route) }
            Self.record("ElevenLabsContracts4.V1.SpeechEngine.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SpeechEngine.List.route) }
            Self.record("ElevenLabsContracts4.V1.SpeechEngine.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SpeechEngine.Create.route) }
            Self.record("ElevenLabsContracts4.V1.SpeechEngine.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SpeechEngine.Get.route) }
            Self.record("ElevenLabsContracts4.V1.SpeechEngine.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SpeechEngine.Update.route) }
            Self.record("ElevenLabsContracts4.V1.SpeechEngine.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.SpeechEngine.Delete.route) }
            Self.record("ElevenLabsContracts4.V1.SpeechEngine.Duplicate.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.SpeechEngine.Duplicate.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Requesters.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Requesters.List.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Tags.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Tags.List.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Tags.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Tags.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Tags.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Tags.Update.route) }
            Self.record("ElevenLabsContracts4.V1.Support.SlaPolicies.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.SlaPolicies.List.route) }
            Self.record("ElevenLabsContracts4.V1.Support.SlaPolicies.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.SlaPolicies.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Support.SlaPolicies.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.SlaPolicies.Get.route) }
            Self.record("ElevenLabsContracts4.V1.Support.SlaPolicies.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.SlaPolicies.Update.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Tickets.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Tickets.List.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Tickets.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Tickets.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Tickets.Messages.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Tickets.Messages.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Tickets.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Tickets.Get.route) }
            Self.record("ElevenLabsContracts4.V1.Support.Tickets.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Support.Tickets.Update.route) }
            Self.record("ElevenLabsContracts4.V1.Music.VideoToMusic.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.VideoToMusic.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Plan.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Plan.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Detailed.Stream.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Detailed.Stream.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Detailed.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Detailed.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Stream.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Stream.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Upload.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Upload.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Music.StemSeparation.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.StemSeparation.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Finetunes.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Finetunes.List.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Finetunes.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Finetunes.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Finetunes.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Finetunes.Get.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Finetunes.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Finetunes.Update.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Finetunes.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Finetunes.Delete.route) }
            Self.record("ElevenLabsContracts4.V1.Music.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Music.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Media.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Media.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Media.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Media.Get.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Items.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Items.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Items.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Items.Delete.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Deliverables.List.route", expected: 4) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Deliverables.List.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Languages.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Languages.List.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Create.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Get.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Update.route) }
            Self.record("ElevenLabsContracts4.V1.Productions.Orders.Submit.route", expected: 3) { Benchmark.consume(ElevenLabsContracts4.V1.Productions.Orders.Submit.route) }
        }
    }
#endif
