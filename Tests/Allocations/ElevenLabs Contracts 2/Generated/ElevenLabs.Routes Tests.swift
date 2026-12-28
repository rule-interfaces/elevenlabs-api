#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ElevenLabs_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.PhoneNumbers.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.PhoneNumbers.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.PhoneNumbers.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.PhoneNumbers.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.PhoneNumbers.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.PhoneNumbers.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.PhoneNumbers.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.PhoneNumbers.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.PhoneNumbers.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.PhoneNumbers.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Llm.List.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Llm.List.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Cancel.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Cancel.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Update.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Update.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Update.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Update.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.CreateRequest.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.CreateRequest.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.GetDocumentationId.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.GetDocumentationId.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.CreateDocumentationId.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.CreateDocumentationId.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Create.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Content.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Content.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.SourceFileUrl.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.SourceFileUrl.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.List.route", expected: 4) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Create.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Create.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Refresh.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Refresh.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.KnowledgeBase.Move.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Move.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Tools.Executions.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Tools.Executions.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Tools.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Tools.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Tools.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Tools.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Tools.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Tools.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Tools.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Tools.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Tools.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Tools.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Update.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Update.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Get.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.AnalysisItems.List.route", expected: 4) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.AnalysisItems.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.AnalysisItems.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.AnalysisItems.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.AnalysisItems.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.AnalysisItems.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.AnalysisItems.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.AnalysisItems.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.AnalysisItems.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.AnalysisItems.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.AnalysisItems.Copy.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.AnalysisItems.Copy.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Settings.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Settings.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Settings.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Settings.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Secrets.Dependencies.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Secrets.Dependencies.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Secrets.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Secrets.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Secrets.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Secrets.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Secrets.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Secrets.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Secrets.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Secrets.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Secrets.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Secrets.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.BatchCalling.Export.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.BatchCalling.Export.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.BatchCalling.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.BatchCalling.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.BatchCalling.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.BatchCalling.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.BatchCalling.Cancel.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.BatchCalling.Cancel.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.BatchCalling.Retry.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.BatchCalling.Retry.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.Tools.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.Tools.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Update.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Update.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Create.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Delete.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Delete.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.McpServers.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.McpServers.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.WhatsappAccounts.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.WhatsappAccounts.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Replace.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Replace.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.PauseAll.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.PauseAll.Create.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.StopAll.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.StopAll.Create.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Create.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.List.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.List.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Create.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Create.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Delete.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Delete.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Progress.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Progress.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.List.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.List.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.FollowUpRequests.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.FollowUpRequests.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.List.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.List.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Get.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Pause.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Pause.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Resume.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Resume.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Stop.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Stop.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.List.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.List.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Retry.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Retry.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Resolve.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Resolve.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.EnvironmentVariables.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.EnvironmentVariables.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Get.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Update.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Environments.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Environments.List.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Environments.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Environments.Create.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Environments.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Environments.Delete.route) }
            Self.record("ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.List.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.List.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Create.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Get.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Get.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Update.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Update.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Delete.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Delete.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Replace.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Replace.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Delete.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Delete.route)
            }
            Self.record("ElevenLabsContracts2.V1.Convai.Realtime.ClientSecrets.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts2.V1.Convai.Realtime.ClientSecrets.Create.route) }
        }
    }
#endif
