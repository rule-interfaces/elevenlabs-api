# elevenlabs-api

An unofficial interface for the ElevenLabs API. Not affiliated with or endorsed by ElevenLabs.

Use this package when a program makes speech, transcribes audio, dubs, or runs voice agents through the ElevenLabs API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/elevenlabs-api", branch: "main")`
- `.product(name: "ElevenLabs", package: "elevenlabs-api")`
- `.product(name: "ElevenLabs HTTP Client", package: "elevenlabs-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "ElevenLabs Test Support", package: "elevenlabs-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ElevenLabs` (library)
- `ElevenLabs HTTP Client` (library)
- `ElevenLabs Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ElevenLabs

- `ElevenLabs.Key` (struct)
- `ElevenLabs.Key.Error` (enum)
- `ElevenLabs.Path.V1.Asset` (struct)
- `ElevenLabs.Path.V1.Assets` (struct)
- `ElevenLabs.Path.V1.AudioNativeStep` (struct)
- `ElevenLabs.Path.V1.AudioNativeStep.Settings` (struct)
- `ElevenLabs.Path.V1.Convai.AgentqaTicket` (struct)
- `ElevenLabs.Path.V1.Convai.AnalysisItem` (struct)
- `ElevenLabs.Path.V1.Convai.AnalysisItem.Attachments` (struct)
- `ElevenLabs.Path.V1.Convai.AnalysisItem.DependentAgents` (struct)
- `ElevenLabs.Path.V1.Convai.AnalysisItem.Versions` (struct)
- `ElevenLabs.Path.V1.Convai.AnalysisItems` (struct)
- `ElevenLabs.Path.V1.Convai.Batch` (struct)
- `ElevenLabs.Path.V1.Convai.Batch.Export` (struct)
- `ElevenLabs.Path.V1.Convai.BatchCalling` (struct)
- `ElevenLabs.Path.V1.Convai.BatchCalling.Submit` (struct)
- `ElevenLabs.Path.V1.Convai.BatchCalling.Workspace` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Analysis` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Evaluations` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Evaluations.Run` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Run` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Audio` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.File` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Files` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Messages` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Messages.Stream` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.SipMessages` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Summary` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Tag` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Tags` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Turn` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Turn.Events` (struct)
- `ElevenLabs.Path.V1.Convai.ConversationStep.Turns` (struct)
- `ElevenLabs.Path.V1.Convai.Document` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.Chunk` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.ChunkStep` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.ChunkingOverride` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.Chunks` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.Content` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.DependentAgents` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.RagIndex` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.RagIndexStep` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.SourceFileUrl` (struct)
- `ElevenLabs.Path.V1.Convai.Documentation.UpdateFile` (struct)
- `ElevenLabs.Path.V1.Convai.EnvVar` (struct)
- `ElevenLabs.Path.V1.Convai.Environment` (struct)
- `ElevenLabs.Path.V1.Convai.EnvironmentVariables` (struct)
- `ElevenLabs.Path.V1.Convai.Environments` (struct)
- `ElevenLabs.Path.V1.Convai.Issue` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.CrawlJob` (struct)
- `ElevenLabs.Path.V1.Convai.McpServer` (struct)
- `ElevenLabs.Path.V1.Convai.McpServer.ApprovalPolicy` (struct)
- `ElevenLabs.Path.V1.Convai.McpServer.ToolApprovals` (struct)
- `ElevenLabs.Path.V1.Convai.McpServer.ToolApprovals.Item` (struct)
- `ElevenLabs.Path.V1.Convai.McpServer.ToolConfigs` (struct)
- `ElevenLabs.Path.V1.Convai.McpServer.ToolConfigs.Item` (struct)
- `ElevenLabs.Path.V1.Convai.McpServer.Tools` (struct)
- `ElevenLabs.Path.V1.Convai.McpServers` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Attention` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.AttentionStep` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Calls` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Export` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.FollowUpRequests` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Lead` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Leads` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Progress` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns.PauseAll` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns.StopAll` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns.Submit` (struct)
- `ElevenLabs.Path.V1.Convai.OutboundCampaigns.Config` (struct)
- `ElevenLabs.Path.V1.Convai.Realtime` (struct)
- `ElevenLabs.Path.V1.Convai.Realtime.ClientSecrets` (struct)
- `ElevenLabs.Path.V1.Convai.Realtime.Conversation` (struct)
- `ElevenLabs.Path.V1.Convai.Realtime.Conversation.ConversationGroup` (struct)
- `ElevenLabs.Path.V1.Convai.Realtime.ConversationGroup` (struct)
- `ElevenLabs.Path.V1.Convai.Realtime.ConversationGroups` (struct)
- `ElevenLabs.Path.V1.Convai.Realtime.Conversations` (struct)
- `ElevenLabs.Path.V1.Convai.Secret` (struct)
- `ElevenLabs.Path.V1.Convai.Secret.Dependencies` (struct)
- `ElevenLabs.Path.V1.Convai.Secret.ResourceType` (struct)
- `ElevenLabs.Path.V1.Convai.Secrets` (struct)
- `ElevenLabs.Path.V1.Convai.Settings` (struct)
- `ElevenLabs.Path.V1.Convai.Settings.Dashboard` (struct)
- `ElevenLabs.Path.V1.Convai.SipTrunk` (struct)
- `ElevenLabs.Path.V1.Convai.SipTrunk.OutboundCall` (struct)
- `ElevenLabs.Path.V1.Convai.Tag` (struct)
- `ElevenLabs.Path.V1.Convai.Test` (struct)
- `ElevenLabs.Path.V1.Convai.TestInvocation` (struct)
- `ElevenLabs.Path.V1.Convai.Tool` (struct)
- `ElevenLabs.Path.V1.Convai.Tool.DependentAgents` (struct)
- `ElevenLabs.Path.V1.Convai.Tool.Executions` (struct)
- `ElevenLabs.Path.V1.Convai.Tools` (struct)
- `ElevenLabs.Path.V1.Convai.WhatsappAccounts` (struct)
- `ElevenLabs.Path.V1.Convai.WhatsappAccounts.Item` (struct)
- `ElevenLabs.Path.V1.DubbingStep` (struct)
- `ElevenLabs.Path.V1.DubbingStep.Audio` (struct)
- `ElevenLabs.Path.V1.DubbingStep.Audio.Item` (struct)
- `ElevenLabs.Path.V1.DubbingStep.Transcript` (struct)
- `ElevenLabs.Path.V1.DubbingStep.Transcript.Item` (struct)
- `ElevenLabs.Path.V1.DubbingStep.Transcripts` (struct)
- `ElevenLabs.Path.V1.DubbingStep.Transcripts.Item` (struct)
- `ElevenLabs.Path.V1.DubbingStep.Transcripts.Item.Format` (struct)
- `ElevenLabs.Path.V1.DubbingStep.Transcripts.Item.FormatType` (struct)
- `ElevenLabs.Path.V1.Flows` (struct)
- `ElevenLabs.Path.V1.Flows.Image` (struct)
- `ElevenLabs.Path.V1.Flows.Image.Item` (struct)
- `ElevenLabs.Path.V1.Flows.Template` (struct)
- `ElevenLabs.Path.V1.Flows.Template.Run` (struct)
- `ElevenLabs.Path.V1.Flows.Template.Runs` (struct)
- `ElevenLabs.Path.V1.Flows.Templates` (struct)
- `ElevenLabs.Path.V1.Flows.TextToSpeech` (struct)
- `ElevenLabs.Path.V1.Flows.TextToSpeech.Item` (struct)
- `ElevenLabs.Path.V1.Flows.Video` (struct)
- `ElevenLabs.Path.V1.Flows.Video.Item` (struct)
- `ElevenLabs.Path.V1.GeneratedVoice` (struct)
- `ElevenLabs.Path.V1.GeneratedVoice.Stream` (struct)
- `ElevenLabs.Path.V1.HistoryItem` (struct)
- `ElevenLabs.Path.V1.HistoryItem.Audio` (struct)
- `ElevenLabs.Path.V1.LipsyncStep` (struct)
- `ElevenLabs.Path.V1.Music` (struct)
- `ElevenLabs.Path.V1.Music.Detailed` (struct)
- `ElevenLabs.Path.V1.Music.Detailed.Stream` (struct)
- `ElevenLabs.Path.V1.Music.Finetune` (struct)
- `ElevenLabs.Path.V1.Music.Finetunes` (struct)
- `ElevenLabs.Path.V1.Music.Plan` (struct)
- `ElevenLabs.Path.V1.Music.StemSeparation` (struct)
- `ElevenLabs.Path.V1.Music.Stream` (struct)
- `ElevenLabs.Path.V1.Music.Upload` (struct)
- `ElevenLabs.Path.V1.Music.VideoToMusic` (struct)
- `ElevenLabs.Path.V1.Productions` (struct)
- `ElevenLabs.Path.V1.Productions.Order` (struct)
- `ElevenLabs.Path.V1.Productions.Order.Deliverables` (struct)
- `ElevenLabs.Path.V1.Productions.Order.Item` (struct)
- `ElevenLabs.Path.V1.Productions.Order.Items` (struct)
- `ElevenLabs.Path.V1.Productions.Order.Media` (struct)
- `ElevenLabs.Path.V1.Productions.Order.MediaStep` (struct)
- `ElevenLabs.Path.V1.Productions.Orders` (struct)
- `ElevenLabs.Path.V1.Productions.Orders.Languages` (struct)
- `ElevenLabs.Path.V1.Productions.Orders.OrderItemKind` (struct)
- `ElevenLabs.Path.V1.PronunciationDictionary` (struct)
- `ElevenLabs.Path.V1.Reception` (struct)
- `ElevenLabs.Path.V1.Reception.Agent` (struct)
- `ElevenLabs.Path.V1.Reception.Agent.Conversations` (struct)
- `ElevenLabs.Path.V1.Reception.Agent.Procedure` (struct)
- `ElevenLabs.Path.V1.Reception.Agent.Procedures` (struct)
- `ElevenLabs.Path.V1.Reception.Agent.Rules` (struct)
- `ElevenLabs.Path.V1.Reception.Agent.Rules.Item` (struct)
- `ElevenLabs.Path.V1.Reception.Agent.TransferRules` (struct)
- `ElevenLabs.Path.V1.Reception.Agent.TransferRules.Item` (struct)
- `ElevenLabs.Path.V1.Reception.AgentInfo` (struct)
- `ElevenLabs.Path.V1.Reception.Asset` (struct)
- `ElevenLabs.Path.V1.Reception.Assets` (struct)
- `ElevenLabs.Path.V1.Reception.Conversation` (struct)
- `ElevenLabs.Path.V1.Reception.Conversation.Recording` (struct)
- `ElevenLabs.Path.V1.Reception.Conversations` (struct)
- `ElevenLabs.Path.V1.Reception.CustomerFacingAgents` (struct)
- `ElevenLabs.Path.V1.Reception.Holiday` (struct)
- `ElevenLabs.Path.V1.Reception.Holidays` (struct)
- `ElevenLabs.Path.V1.Reception.KnowledgeSources` (struct)
- `ElevenLabs.Path.V1.Reception.KnowledgeSources.Urls` (struct)
- `ElevenLabs.Path.V1.Reception.Location` (struct)
- `ElevenLabs.Path.V1.Reception.Locations` (struct)
- `ElevenLabs.Path.V1.Reception.PhoneNumbers` (struct)
- `ElevenLabs.Path.V1.Reception.PhoneNumbers.Assignments` (struct)
- `ElevenLabs.Path.V1.Reception.PhoneNumbers.PhoneAssignment` (struct)
- `ElevenLabs.Path.V1.Reception.Product` (struct)
- `ElevenLabs.Path.V1.Reception.Product.Stock` (struct)
- `ElevenLabs.Path.V1.Reception.Product.Stock.Adjust` (struct)
- `ElevenLabs.Path.V1.Reception.Products` (struct)
- `ElevenLabs.Path.V1.Reception.PronunciationRules` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Batch` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Billing` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Billing.Invoice` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Billing.Invoices` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Billing.Upcoming` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.BulkOperations` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.EmailBranding` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.TierLadder` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.WelcomeEmail` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.WelcomeEmail.Reset` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.BillingPeriods` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription.CancelDowngrade` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription.Restore` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Invites` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Invites.Resend` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Invites.Revoke` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Members` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.User` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspace.Usage` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspaces` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspaces.BillingPeriods` (struct)
- `ElevenLabs.Path.V1.Reception.Reseller.Workspaces.Usage` (struct)
- `ElevenLabs.Path.V1.Reception.Service` (struct)
- `ElevenLabs.Path.V1.Reception.Services` (struct)
- `ElevenLabs.Path.V1.Reception.Source` (struct)
- `ElevenLabs.Path.V1.Reception.Staff` (struct)
- `ElevenLabs.Path.V1.Reception.StaffStep` (struct)
- `ElevenLabs.Path.V1.Reception.Team` (struct)
- `ElevenLabs.Path.V1.Reception.Team.Invites` (struct)
- `ElevenLabs.Path.V1.Reception.Team.Members` (struct)
- `ElevenLabs.Path.V1.Reception.Team.User` (struct)
- `ElevenLabs.Path.V1.ServiceAccountUser` (struct)
- `ElevenLabs.Path.V1.ServiceAccountUser.ApiKey` (struct)
- `ElevenLabs.Path.V1.ServiceAccountUser.ApiKeys` (struct)
- `ElevenLabs.Path.V1.SpeechEngine` (struct)
- `ElevenLabs.Path.V1.SpeechEngineStep` (struct)
- `ElevenLabs.Path.V1.Support` (struct)
- `ElevenLabs.Path.V1.Support.Policy` (struct)
- `ElevenLabs.Path.V1.Support.Requesters` (struct)
- `ElevenLabs.Path.V1.Support.Requesters.Sync` (struct)
- `ElevenLabs.Path.V1.Support.Requesters.Sync.Slack` (struct)
- `ElevenLabs.Path.V1.Support.SlaPolicies` (struct)
- `ElevenLabs.Path.V1.Support.Tag` (struct)
- `ElevenLabs.Path.V1.Support.Tags` (struct)
- `ElevenLabs.Path.V1.Support.Ticket` (struct)
- `ElevenLabs.Path.V1.Support.Tickets` (struct)
- `ElevenLabs.Path.V1.TokenType` (struct)
- `ElevenLabs.Path.V1.Version` (struct)
- `ElevenLabs.Path.V1.Version.Download` (struct)
- `ElevenLabs.Path.V2` (struct)
- `ElevenLabs.Path.V2.Voices` (struct)

### ElevenLabs_Calls_1

- `ElevenLabs.API` (typealias)
- `ElevenLabs.Path` (struct)
- `ElevenLabs.Path.V1` (struct)
- `ElevenLabs.Path.V1.AudioEffects` (struct)
- `ElevenLabs.Path.V1.AudioEffects.Catalog` (struct)
- `ElevenLabs.Path.V1.AudioIsolation` (struct)
- `ElevenLabs.Path.V1.AudioIsolation.History` (struct)
- `ElevenLabs.Path.V1.AudioIsolation.HistoryItem` (struct)
- `ElevenLabs.Path.V1.AudioIsolation.Stream` (struct)
- `ElevenLabs.Path.V1.AudioNative` (struct)
- `ElevenLabs.Path.V1.AudioNative.Content` (struct)
- `ElevenLabs.Path.V1.ContentProvenance` (struct)
- `ElevenLabs.Path.V1.ContentProvenance.Watermark` (struct)
- `ElevenLabs.Path.V1.Convai` (struct)
- `ElevenLabs.Path.V1.Convai.Agent` (struct)
- `ElevenLabs.Path.V1.Convai.Agent.Item` (struct)
- `ElevenLabs.Path.V1.Convai.Agent.Item.KnowledgeBase` (struct)
- `ElevenLabs.Path.V1.Convai.Agent.Item.KnowledgeBase.Size` (struct)
- `ElevenLabs.Path.V1.Convai.Agent.Item.LlmUsage` (struct)
- `ElevenLabs.Path.V1.Convai.Agent.Item.LlmUsage.Calculate` (struct)
- `ElevenLabs.Path.V1.Convai.AgentTesting` (struct)
- `ElevenLabs.Path.V1.Convai.AgentTesting.BulkMove` (struct)
- `ElevenLabs.Path.V1.Convai.AgentTesting.Create` (struct)
- `ElevenLabs.Path.V1.Convai.AgentTesting.Folder` (struct)
- `ElevenLabs.Path.V1.Convai.AgentTesting.Folders` (struct)
- `ElevenLabs.Path.V1.Convai.AgentTesting.Summaries` (struct)
- `ElevenLabs.Path.V1.Convai.Agents` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Create` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Branch` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure.Draft` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure.Visibility` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedures` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedures.Compile` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Branch.RebasePreview` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Branches` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Deployments` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Drafts` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.HoldAudio` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Issues` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Issues.AssignableUsers` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Link` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.MergeProposal` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.MergeProposals` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.SimulateConversation` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.SimulateConversation.Stream` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.SourceBranch` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.SourceBranch.MergePreview` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.SubagentDependents` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Topics` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.TriageTickets` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.TriageTickets.AssignableUsers` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Entities` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Entity` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Erase` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Export` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Fact` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Facts` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Version` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Versions` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Item.Widget` (struct)
- `ElevenLabs.Path.V1.Convai.Agents.Summaries` (struct)
- `ElevenLabs.Path.V1.Convai.Analytics` (struct)
- `ElevenLabs.Path.V1.Convai.Analytics.LiveCount` (struct)
- `ElevenLabs.Path.V1.Convai.Conversation` (struct)
- `ElevenLabs.Path.V1.Convai.Conversation.GetSignedUrl` (struct)
- `ElevenLabs.Path.V1.Convai.Conversation.Token` (struct)
- `ElevenLabs.Path.V1.Convai.Conversations` (struct)
- `ElevenLabs.Path.V1.Convai.Conversations.Messages` (struct)
- `ElevenLabs.Path.V1.Convai.Conversations.Messages.SmartSearch` (struct)
- `ElevenLabs.Path.V1.Convai.Conversations.Messages.TextSearch` (struct)
- `ElevenLabs.Path.V1.Convai.Conversations.Resolve` (struct)
- `ElevenLabs.Path.V1.Convai.Exotel` (struct)
- `ElevenLabs.Path.V1.Convai.Exotel.OutboundCall` (struct)
- `ElevenLabs.Path.V1.Convai.Issues` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.BulkDelete` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.BulkMove` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.Crawl` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.DependentAgents` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.File` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.Folder` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.RagIndex` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.Search` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.Summaries` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.Text` (struct)
- `ElevenLabs.Path.V1.Convai.KnowledgeBase.Url` (struct)
- `ElevenLabs.Path.V1.Convai.Llm` (struct)
- `ElevenLabs.Path.V1.Convai.Llm.List` (struct)
- `ElevenLabs.Path.V1.Convai.LlmUsage` (struct)
- `ElevenLabs.Path.V1.Convai.LlmUsage.Calculate` (struct)
- `ElevenLabs.Path.V1.Convai.PhoneNumbers` (struct)
- `ElevenLabs.Path.V1.Convai.PhoneNumbers.Item` (struct)
- `ElevenLabs.Path.V1.Convai.PhoneNumbers.Item.SipMessages` (struct)
- `ElevenLabs.Path.V1.Convai.Tags` (struct)
- `ElevenLabs.Path.V1.Convai.TestInvocations` (struct)
- `ElevenLabs.Path.V1.Convai.TriageTickets` (struct)
- `ElevenLabs.Path.V1.Convai.Twilio` (struct)
- `ElevenLabs.Path.V1.Convai.Twilio.OutboundCall` (struct)
- `ElevenLabs.Path.V1.Convai.Twilio.RegisterCall` (struct)
- `ElevenLabs.Path.V1.Convai.Users` (struct)
- `ElevenLabs.Path.V1.Convai.Users.FindByIdentity` (struct)
- `ElevenLabs.Path.V1.Convai.V2` (struct)
- `ElevenLabs.Path.V1.Convai.V2.PhoneNumbers` (struct)
- `ElevenLabs.Path.V1.Convai.Whatsapp` (struct)
- `ElevenLabs.Path.V1.Convai.Whatsapp.OutboundCall` (struct)
- `ElevenLabs.Path.V1.Convai.Whatsapp.OutboundMessage` (struct)
- `ElevenLabs.Path.V1.Dubbing` (struct)
- `ElevenLabs.Path.V1.Dubbing.Project` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.Language` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.Regenerate` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.Segment` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.SegmentStep` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.Segments` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript.Segment` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript.SegmentStep` (struct)
- `ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript.Segments` (struct)
- `ElevenLabs.Path.V1.Dubbing.Resource` (struct)
- `ElevenLabs.Path.V1.Dubbing.ResourceStep` (struct)
- `ElevenLabs.Path.V1.Dubbing.ResourceStep.Render` (struct)
- `ElevenLabs.Path.V1.Dubbing.ResourceStep.Render.Item` (struct)
- `ElevenLabs.Path.V1.Dubbing.ResourceStep.Segment` (struct)
- `ElevenLabs.Path.V1.Dubbing.ResourceStep.Segment.Item` (struct)
- `ElevenLabs.Path.V1.Dubbing.ResourceStep.SegmentStep` (struct)
- `ElevenLabs.Path.V1.Dubbing.ResourceStep.Speaker` (struct)
- `ElevenLabs.Path.V1.Dubbing.ResourceStep.SpeakerStep` (struct)
- `ElevenLabs.Path.V1.Dubbing.ResourceStep.SpeakerStep.SimilarVoices` (struct)
- `ElevenLabs.Path.V1.ForcedAlignment` (struct)
- `ElevenLabs.Path.V1.History` (struct)
- `ElevenLabs.Path.V1.History.Download` (struct)
- `ElevenLabs.Path.V1.Lipsync` (struct)
- `ElevenLabs.Path.V1.Models` (struct)
- `ElevenLabs.Path.V1.PronunciationDictionaries` (struct)
- `ElevenLabs.Path.V1.PronunciationDictionaries.AddFromFile` (struct)
- `ElevenLabs.Path.V1.PronunciationDictionaries.AddFromRules` (struct)
- `ElevenLabs.Path.V1.ServiceAccounts` (struct)
- `ElevenLabs.Path.V1.SharedVoices` (struct)
- `ElevenLabs.Path.V1.SimilarVoices` (struct)
- `ElevenLabs.Path.V1.SingleUseToken` (struct)
- `ElevenLabs.Path.V1.SoundGeneration` (struct)
- `ElevenLabs.Path.V1.SpeechToText` (struct)
- `ElevenLabs.Path.V1.SpeechToText.Transcription` (struct)
- `ElevenLabs.Path.V1.SpeechToText.Transcripts` (struct)
- `ElevenLabs.Path.V1.Studio` (struct)
- `ElevenLabs.Path.V1.Studio.Podcasts` (struct)
- `ElevenLabs.Path.V1.Studio.Project` (struct)
- `ElevenLabs.Path.V1.Studio.Project.Chapter` (struct)
- `ElevenLabs.Path.V1.Studio.Project.Chapter.ChapterSnapshot` (struct)
- `ElevenLabs.Path.V1.Studio.Project.Chapter.Snapshots` (struct)
- `ElevenLabs.Path.V1.Studio.Project.Chapters` (struct)
- `ElevenLabs.Path.V1.Studio.Project.MutedTracks` (struct)
- `ElevenLabs.Path.V1.Studio.Project.ProjectSnapshot` (struct)
- `ElevenLabs.Path.V1.Studio.Project.Snapshots` (struct)
- `ElevenLabs.Path.V1.Studio.Projects` (struct)
- `ElevenLabs.Path.V1.TextToDialogue` (struct)
- `ElevenLabs.Path.V1.TextToDialogue.Stream` (struct)
- `ElevenLabs.Path.V1.TextToDialogue.Stream.WithTimestamps` (struct)
- `ElevenLabs.Path.V1.TextToDialogue.WithTimestamps` (struct)
- `ElevenLabs.Path.V1.TextToSpeech` (struct)
- `ElevenLabs.Path.V1.TextToSpeech.Item` (struct)
- `ElevenLabs.Path.V1.TextToSpeech.Item.Stream` (struct)
- `ElevenLabs.Path.V1.TextToSpeech.Item.Stream.WithTimestamps` (struct)
- `ElevenLabs.Path.V1.TextToVoice` (struct)
- `ElevenLabs.Path.V1.TextToVoice.CreatePreviews` (struct)
- `ElevenLabs.Path.V1.TextToVoice.Design` (struct)
- `ElevenLabs.Path.V1.TextToVoice.Item` (struct)
- `ElevenLabs.Path.V1.Usage` (struct)
- `ElevenLabs.Path.V1.Usage.CharacterStats` (struct)
- `ElevenLabs.Path.V1.User` (struct)
- `ElevenLabs.Path.V1.User.Subscription` (struct)
- `ElevenLabs.Path.V1.VoiceChanger` (struct)
- `ElevenLabs.Path.V1.VoiceChanger.Item` (struct)
- `ElevenLabs.Path.V1.Voices` (struct)
- `ElevenLabs.Path.V1.Voices.Accents` (struct)
- `ElevenLabs.Path.V1.Voices.Add` (struct)
- `ElevenLabs.Path.V1.Voices.Add.Item` (struct)
- `ElevenLabs.Path.V1.Voices.Collection` (struct)
- `ElevenLabs.Path.V1.Voices.Collection.Voice` (struct)
- `ElevenLabs.Path.V1.Voices.Collection.VoiceStep` (struct)
- `ElevenLabs.Path.V1.Voices.Collections` (struct)
- `ElevenLabs.Path.V1.Voices.Item` (struct)
- `ElevenLabs.Path.V1.Voices.Item.Sample` (struct)
- `ElevenLabs.Path.V1.Voices.Item.Sample.Audio` (struct)
- `ElevenLabs.Path.V1.Voices.Item.Samples` (struct)
- `ElevenLabs.Path.V1.Voices.Item.Settings` (struct)
- `ElevenLabs.Path.V1.Voices.Item.Settings.Edit` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc.Item` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc.Item.Captcha` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc.Item.Sample` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Audio` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speaker` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speaker.Audio` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speakers` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Waveform` (struct)
- `ElevenLabs.Path.V1.Voices.Pvc.Item.Samples` (struct)
- `ElevenLabs.Path.V1.Voices.Settings` (struct)
- `ElevenLabs.Path.V1.Voices.Settings.Default` (struct)
- `ElevenLabs.Path.V1.Workspace` (struct)
- `ElevenLabs.Path.V1.Workspace.Analytics` (struct)
- `ElevenLabs.Path.V1.Workspace.Analytics.Query` (struct)
- `ElevenLabs.Path.V1.Workspace.Analytics.Query.UsageByProductOverTime` (struct)
- `ElevenLabs.Path.V1.Workspace.Analytics.Requests` (struct)
- `ElevenLabs.Path.V1.Workspace.Analytics.Usage` (struct)
- `ElevenLabs.Path.V1.Workspace.AuditLogs` (struct)
- `ElevenLabs.Path.V1.Workspace.AuthConnection` (struct)
- `ElevenLabs.Path.V1.Workspace.AuthConnections` (struct)
- `ElevenLabs.Path.V1.Workspace.Group` (struct)
- `ElevenLabs.Path.V1.Workspace.Group.Members` (struct)
- `ElevenLabs.Path.V1.Workspace.Group.Members.Remove` (struct)
- `ElevenLabs.Path.V1.Workspace.Group.UsageLimit` (struct)
- `ElevenLabs.Path.V1.Workspace.Groups` (struct)
- `ElevenLabs.Path.V1.Workspace.Groups.Search` (struct)
- `ElevenLabs.Path.V1.Workspace.Invites` (struct)
- `ElevenLabs.Path.V1.Workspace.Invites.Add` (struct)
- `ElevenLabs.Path.V1.Workspace.Invites.AddBulk` (struct)
- `ElevenLabs.Path.V1.Workspace.Members` (struct)
- `ElevenLabs.Path.V1.Workspace.Resource` (struct)
- `ElevenLabs.Path.V1.Workspace.Resources` (struct)
- `ElevenLabs.Path.V1.Workspace.User` (struct)
- `ElevenLabs.Path.V1.Workspace.User.UsageLimit` (struct)
- `ElevenLabs.Path.V1.Workspace.Webhook` (struct)
- `ElevenLabs.Path.V1.Workspace.Webhook.Deliveries` (struct)
- `ElevenLabs.Path.V1.Workspace.Webhook.Delivery` (struct)
- `ElevenLabs.Path.V1.Workspace.Webhooks` (struct)
- `ElevenLabs.Path.V1.Workspaces` (struct)
- `ElevenLabs.Path.V1.Workspaces.ApiKeys` (struct)
- `ElevenLabs.Path.V1.Workspaces.ApiKeys.Disable` (struct)
- `ElevenLabs.Path.V1.Workspaces.ApiKeys.ThirdPartyDisabling` (struct)
- `ElevenLabsContracts` (enum)
- `ElevenLabsContracts.API` (struct)
- `ElevenLabsContracts.API.Interface` (protocol)
- `ElevenLabsContracts.API.V1` (struct)
- `ElevenLabsContracts.API.V1.Assets` (typealias)
- `ElevenLabsContracts.API.V1.AudioEffects` (typealias)
- `ElevenLabsContracts.API.V1.AudioIsolation` (typealias)
- `ElevenLabsContracts.API.V1.AudioNative` (typealias)
- `ElevenLabsContracts.API.V1.ContentProvenance` (typealias)
- `ElevenLabsContracts.API.V1.Convai` (typealias)
- `ElevenLabsContracts.API.V1.Dubbing` (typealias)
- `ElevenLabsContracts.API.V1.Flows` (typealias)
- `ElevenLabsContracts.API.V1.ForcedAlignment` (typealias)
- `ElevenLabsContracts.API.V1.History` (typealias)
- `ElevenLabsContracts.API.V1.Interface` (protocol)
- `ElevenLabsContracts.API.V1.Lipsync` (typealias)
- `ElevenLabsContracts.API.V1.Models` (typealias)
- `ElevenLabsContracts.API.V1.Music` (typealias)
- `ElevenLabsContracts.API.V1.Productions` (typealias)
- `ElevenLabsContracts.API.V1.PronunciationDictionaries` (typealias)
- `ElevenLabsContracts.API.V1.Reception` (typealias)
- `ElevenLabsContracts.API.V1.ServiceAccounts` (typealias)
- `ElevenLabsContracts.API.V1.SharedVoices` (typealias)
- `ElevenLabsContracts.API.V1.SimilarVoices` (typealias)
- `ElevenLabsContracts.API.V1.SingleUseToken` (typealias)
- `ElevenLabsContracts.API.V1.SoundGeneration` (typealias)
- `ElevenLabsContracts.API.V1.SpeechEngine` (typealias)
- `ElevenLabsContracts.API.V1.SpeechToText` (typealias)
- `ElevenLabsContracts.API.V1.Studio` (typealias)
- `ElevenLabsContracts.API.V1.Support` (typealias)
- `ElevenLabsContracts.API.V1.TextToDialogue` (typealias)
- `ElevenLabsContracts.API.V1.TextToSpeech` (typealias)
- `ElevenLabsContracts.API.V1.TextToVoice` (typealias)
- `ElevenLabsContracts.API.V1.Usage` (typealias)
- `ElevenLabsContracts.API.V1.User` (typealias)
- `ElevenLabsContracts.API.V1.VoiceChanger` (typealias)
- `ElevenLabsContracts.API.V1.Voices` (typealias)
- `ElevenLabsContracts.API.V1.Workspace` (typealias)
- `ElevenLabsContracts.API.V1.Workspaces` (typealias)
- `ElevenLabsContracts.API.V2` (struct)
- `ElevenLabsContracts.API.V2.Interface` (protocol)
- `ElevenLabsContracts.API.V2.Voices` (struct)
- `ElevenLabsContracts.API.V2.Voices.Interface` (protocol)
- `ElevenLabsContracts.API.V2.Voices.Request` (enum)
- `ElevenLabsContracts.API.V2.Voices.Request.ListQuery` (struct)

### ElevenLabs_Contracts_1

- `ElevenLabsContracts1` (enum)
- `ElevenLabsContracts1.V1` (enum)
- `ElevenLabsContracts1.V1.Convai` (enum)
- `ElevenLabsContracts1.V1.Convai.Agent` (struct)
- `ElevenLabsContracts1.V1.Convai.Agent.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase` (struct)
- `ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase.Size` (struct)
- `ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase.Size.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agent.LlmUsage` (struct)
- `ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate` (struct)
- `ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create.ServiceTier` (enum)
- `ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.AgentTesting` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Request.CreateBody` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Folders` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.DeleteQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Reply` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Reply.Get` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Reply.Replace` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SharingMode` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SortMode` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.Types` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ReplaceBody` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries` (struct)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Compile` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Compile.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update.TypeValue` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Merge` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.MergeQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Rebase` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.RebaseQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Revert` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update.ProtectionStatus` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Create.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Create.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Create.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Create.Request.CreateQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Deployments` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Deployments.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Drafts` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Drafts.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.CreateQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.DeleteQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.HoldAudio` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Request.Create.Values` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.AssignableUsers` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.AssignableUsers.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.Request.Create.Priority` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.Request.ListQuery.Priorities` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.Request.ListQuery.Sources` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Issues.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Link` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Link.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Comments` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Merge` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews.State` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.Avatar` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.Avatar.Values` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.DeleteQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.Duplicate` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.RunTests` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Request.UpdateQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.RequestValues` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.RequestValues.CallAsFunction` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Summaries` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Summaries.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Summaries.Reply` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Summaries.Reply.Get` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Summaries.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Summaries.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Topics` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Topics.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Topics.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.AssignableUsers` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.AssignableUsers.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create.Priority` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Priorities` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Sources` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Entities` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Entities.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Facts` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Facts.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Versions` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Versions.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Widget` (struct)
- `ElevenLabsContracts1.V1.Convai.Agents.Widget.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Agents.Widget.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Agents.Widget.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversation` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversation.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversation.Token` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversation.Token.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversation.Token.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversation.Token.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create.Scope` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Run` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Run.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Audio` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Audio.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Files` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Files.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Files.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Files.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Files.Request.Create.Values` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply.CallAsFunctionHeaders` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply.CallAsFunctionHeaders.Values` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction.Input` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Create.Part` (typealias)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create.Input` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.CallSuccessful` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationInitiationSource` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationProductType` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ExcludeStatuses` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SummaryMode` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Reply` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Reply.StopHeaders` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Reply.StopHeaders.Values` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback.FeedbackValue` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery.Format` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.CallSuccessful` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationInitiationSource` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationProductType` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ExcludeStatuses` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.GuardrailTypes` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SummaryMode` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Resolve` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.SipMessages` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.SipMessages.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.SipMessages.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.SipMessages.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Summary` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Summary.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Summary.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Summary.Request.GetQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Tags` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Tags.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Tags.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Tags.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Turns` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Get.Part` (typealias)
- `ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Request.GetHeaders` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts1.V1.Convai.Conversations.Turns.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Exotel` (struct)
- `ElevenLabsContracts1.V1.Convai.Exotel.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Exotel.OutboundCall` (struct)
- `ElevenLabsContracts1.V1.Convai.Exotel.OutboundCall.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Exotel.OutboundCall.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Exotel.OutboundCall.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Issues` (struct)
- `ElevenLabsContracts1.V1.Convai.Issues.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Issues.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.Comments` (struct)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.Create.Priority` (enum)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery.Priorities` (enum)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery.Sources` (enum)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.Merge` (struct)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.TurnComments` (struct)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.Update.Priority` (enum)
- `ElevenLabsContracts1.V1.Convai.Issues.Request.Update.Status` (enum)
- `ElevenLabsContracts1.V1.Convai.Tags` (struct)
- `ElevenLabsContracts1.V1.Convai.Tags.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Tags.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Tags.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Tags.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Tags.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.TestInvocations` (struct)
- `ElevenLabsContracts1.V1.Convai.TestInvocations.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.TestInvocations.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.TestInvocations.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.TestInvocations.Request.Resubmit` (struct)
- `ElevenLabsContracts1.V1.Convai.TestInvocations.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.TriageTickets` (struct)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Comments` (struct)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Create.Priority` (enum)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Priorities` (enum)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Sources` (enum)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Merge` (struct)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.TurnComments` (struct)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update` (struct)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Priority` (enum)
- `ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Status` (enum)
- `ElevenLabsContracts1.V1.Convai.Twilio` (struct)
- `ElevenLabsContracts1.V1.Convai.Twilio.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall` (struct)
- `ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall` (struct)
- `ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create.Direction` (enum)
- `ElevenLabsContracts1.V1.Convai.Users` (struct)
- `ElevenLabsContracts1.V1.Convai.Users.FindByIdentity` (struct)
- `ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Users.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Users.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery` (struct)
- `ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts1.V1.Convai.Whatsapp` (struct)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall` (struct)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage` (struct)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Interface` (protocol)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request` (enum)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create` (struct)
- `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create.TemplateParams` (enum)

### ElevenLabs_Contracts_2

- `ElevenLabsContracts2` (enum)
- `ElevenLabsContracts2.V1` (enum)
- `ElevenLabsContracts2.V1.Convai` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems` (struct)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments` (struct)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update.Source` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents` (struct)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.CreateBody` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.DeleteQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.Kind` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.UpdateBody` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions` (struct)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Analytics` (struct)
- `ElevenLabsContracts2.V1.Convai.Analytics.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Analytics.LiveCount` (struct)
- `ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.BatchCalling` (struct)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Export` (struct)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Export.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Export.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Export.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Submit` (struct)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace` (struct)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.EnvironmentVariables` (struct)
- `ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.CreateBody` (enum)
- `ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery.TypeValue` (enum)
- `ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update.Values` (enum)
- `ElevenLabsContracts2.V1.Convai.Environments` (struct)
- `ElevenLabsContracts2.V1.Convai.Environments.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Environments.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Environments.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Reply` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Reply.Create` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery.EmbeddingModel` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery.EmbeddingModel` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Content` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Content.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery.DependentType` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery.DependentType` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.File` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Request.Create.Values` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Reply` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Reply.CreateRequest` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId.Model` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateRequest` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Get` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Refresh` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Update` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Create.Values` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.CreateQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.DeleteQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.Types` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Move` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery.Types` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.SourceFileUrl` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.SourceFileUrl.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Reply` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Reply.Get` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Reply` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Reply.Update` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Request.Update.Values` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url` (struct)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.Llm` (struct)
- `ElevenLabsContracts2.V1.Convai.Llm.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Llm.List` (struct)
- `ElevenLabsContracts2.V1.Convai.Llm.List.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.LlmUsage` (struct)
- `ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate` (struct)
- `ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate.Request.Create.ServiceTier` (enum)
- `ElevenLabsContracts2.V1.Convai.LlmUsage.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.McpServers` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update.ApprovalPolicy` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ApprovalPolicy` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.AuthConnection` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ExecutionMode` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.InterruptionMode` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.PreToolSpeech` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestHeaders` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestMeta` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSound` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSoundBehavior` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create.ApprovalPolicy` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ExecutionMode` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InputOverrides` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InterruptionMode` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.PreToolSpeech` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound.Choice` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSoundBehavior` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.CreateQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ExecutionMode` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InputOverrides` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InterruptionMode` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.PreToolSpeech` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound.Choice` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSoundBehavior` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.UpdateQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.Tools` (struct)
- `ElevenLabsContracts2.V1.Convai.McpServers.Tools.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.McpServers.Tools.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.McpServers.Tools.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request.Resolve` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.CallResult` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Stage` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.FollowUpRequests` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.FollowUpRequests.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Disposition` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.PauseAll` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.PauseAll.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Progress` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Progress.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Channel` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Mode` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.StopAll` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.StopAll.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.ChannelConfig` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.Variant` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Request.Replace` (struct)
- `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers` (struct)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply` (enum)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.Get` (enum)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.List` (enum)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.Update` (enum)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.CreateBody` (enum)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery.Provider` (enum)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update.LivekitStack` (enum)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages` (struct)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime.ClientSecrets` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime.ClientSecrets.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime.Conversations` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Request.Replace` (struct)
- `ElevenLabsContracts2.V1.Convai.Realtime.Conversations.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Realtime.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Secrets` (struct)
- `ElevenLabsContracts2.V1.Convai.Secrets.Dependencies` (struct)
- `ElevenLabsContracts2.V1.Convai.Secrets.Dependencies.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Secrets.Dependencies.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Secrets.Dependencies.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Secrets.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Secrets.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Secrets.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.Secrets.Request.Create.TypeValue` (enum)
- `ElevenLabsContracts2.V1.Convai.Secrets.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Secrets.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.Secrets.Request.Update.TypeValue` (enum)
- `ElevenLabsContracts2.V1.Convai.Settings` (struct)
- `ElevenLabsContracts2.V1.Convai.Settings.Dashboard` (struct)
- `ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update.Charts` (enum)
- `ElevenLabsContracts2.V1.Convai.Settings.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Settings.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Settings.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.Settings.Request.Update.DefaultLivekitStack` (enum)
- `ElevenLabsContracts2.V1.Convai.SipTrunk` (struct)
- `ElevenLabsContracts2.V1.Convai.SipTrunk.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall` (struct)
- `ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.DependentAgents` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.Executions` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.Executions.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Tools.Executions.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Tools.Executions.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.Tools.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.Create` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.Create.ToolConfig` (enum)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.DeleteQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.GetQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.Types` (enum)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.Update` (struct)
- `ElevenLabsContracts2.V1.Convai.Tools.Request.Update.ToolConfig` (enum)
- `ElevenLabsContracts2.V1.Convai.V2` (struct)
- `ElevenLabsContracts2.V1.Convai.V2.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers` (struct)
- `ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.Provider` (enum)
- `ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts2.V1.Convai.WhatsappAccounts` (struct)
- `ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Interface` (protocol)
- `ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request` (enum)
- `ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request.ListQuery` (struct)
- `ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request.Update` (struct)

### ElevenLabs_Contracts_3

- `ElevenLabsContracts3` (enum)
- `ElevenLabsContracts3.V1` (enum)
- `ElevenLabsContracts3.V1.AudioEffects` (struct)
- `ElevenLabsContracts3.V1.AudioEffects.Catalog` (struct)
- `ElevenLabsContracts3.V1.AudioEffects.Catalog.Interface` (protocol)
- `ElevenLabsContracts3.V1.AudioEffects.Interface` (protocol)
- `ElevenLabsContracts3.V1.AudioIsolation` (struct)
- `ElevenLabsContracts3.V1.AudioIsolation.History` (struct)
- `ElevenLabsContracts3.V1.AudioIsolation.History.Interface` (protocol)
- `ElevenLabsContracts3.V1.AudioIsolation.History.Request` (enum)
- `ElevenLabsContracts3.V1.AudioIsolation.History.Request.ListQuery` (struct)
- `ElevenLabsContracts3.V1.AudioIsolation.Interface` (protocol)
- `ElevenLabsContracts3.V1.AudioIsolation.Request` (enum)
- `ElevenLabsContracts3.V1.AudioIsolation.Request.Create` (struct)
- `ElevenLabsContracts3.V1.AudioIsolation.Request.Create.Values` (struct)
- `ElevenLabsContracts3.V1.AudioIsolation.Request.Create.Values.FileFormat` (enum)
- `ElevenLabsContracts3.V1.AudioIsolation.Stream` (struct)
- `ElevenLabsContracts3.V1.AudioIsolation.Stream.Create.Part` (typealias)
- `ElevenLabsContracts3.V1.AudioIsolation.Stream.Interface` (protocol)
- `ElevenLabsContracts3.V1.AudioIsolation.Stream.Request` (enum)
- `ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create` (struct)
- `ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.Values` (struct)
- `ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.Values.FileFormat` (enum)
- `ElevenLabsContracts3.V1.AudioNative` (struct)
- `ElevenLabsContracts3.V1.AudioNative.Content` (struct)
- `ElevenLabsContracts3.V1.AudioNative.Content.Interface` (protocol)
- `ElevenLabsContracts3.V1.AudioNative.Content.Request` (enum)
- `ElevenLabsContracts3.V1.AudioNative.Content.Request.Create` (struct)
- `ElevenLabsContracts3.V1.AudioNative.Interface` (protocol)
- `ElevenLabsContracts3.V1.AudioNative.Request` (enum)
- `ElevenLabsContracts3.V1.AudioNative.Request.ContentProjectId` (struct)
- `ElevenLabsContracts3.V1.AudioNative.Request.ContentProjectId.Values` (struct)
- `ElevenLabsContracts3.V1.AudioNative.Request.Create` (struct)
- `ElevenLabsContracts3.V1.AudioNative.Request.Create.Values` (struct)
- `ElevenLabsContracts3.V1.AudioNative.Request.Create.Values.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.AudioNative.Settings` (struct)
- `ElevenLabsContracts3.V1.AudioNative.Settings.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Audio` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Audio.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Request.ListQuery` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segments` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segments.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segments.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segments.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Project.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Request.Create.Values` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Request.Create.Values` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Request.Create.Values.Mode` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Request.ListQuery` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.CreationSources` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingModels` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatus` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatuses` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.FilterByCreator` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderBy` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderDirection` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Resource` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Render` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Render.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create.RenderType` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Request.Dub` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Request.Language` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Request.MigrateSegments` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Request.Transcribe` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Request.Translate` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Segment` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Segment` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.SimilarVoices` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.SimilarVoices.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Transcript` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Transcript.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Transcript.Reply` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Transcript.Reply.Get` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Transcript.Request` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery.FormatType` (enum)
- `ElevenLabsContracts3.V1.Dubbing.Transcripts` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Transcripts.Format` (struct)
- `ElevenLabsContracts3.V1.Dubbing.Transcripts.Format.Interface` (protocol)
- `ElevenLabsContracts3.V1.Dubbing.Transcripts.Interface` (protocol)
- `ElevenLabsContracts3.V1.History` (struct)
- `ElevenLabsContracts3.V1.History.Audio` (struct)
- `ElevenLabsContracts3.V1.History.Audio.Interface` (protocol)
- `ElevenLabsContracts3.V1.History.Download` (struct)
- `ElevenLabsContracts3.V1.History.Download.Interface` (protocol)
- `ElevenLabsContracts3.V1.History.Download.Request` (enum)
- `ElevenLabsContracts3.V1.History.Download.Request.Create` (struct)
- `ElevenLabsContracts3.V1.History.Interface` (protocol)
- `ElevenLabsContracts3.V1.History.Request` (enum)
- `ElevenLabsContracts3.V1.History.Request.ListQuery` (struct)
- `ElevenLabsContracts3.V1.History.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts3.V1.History.Request.ListQuery.Source` (enum)
- `ElevenLabsContracts3.V1.History.Request.ListQuery.Sources` (enum)
- `ElevenLabsContracts3.V1.SoundGeneration` (struct)
- `ElevenLabsContracts3.V1.SoundGeneration.Interface` (protocol)
- `ElevenLabsContracts3.V1.SoundGeneration.Reply` (enum)
- `ElevenLabsContracts3.V1.SoundGeneration.Reply.CreateHeaders` (struct)
- `ElevenLabsContracts3.V1.SoundGeneration.Reply.CreateHeaders.Values` (struct)
- `ElevenLabsContracts3.V1.SoundGeneration.Request` (enum)
- `ElevenLabsContracts3.V1.SoundGeneration.Request.Create` (struct)
- `ElevenLabsContracts3.V1.SoundGeneration.Request.Create.ModelId` (enum)
- `ElevenLabsContracts3.V1.SoundGeneration.Request.CreateQuery` (struct)
- `ElevenLabsContracts3.V1.Studio` (struct)
- `ElevenLabsContracts3.V1.Studio.Interface` (protocol)
- `ElevenLabsContracts3.V1.Studio.Podcasts` (struct)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Interface` (protocol)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request` (enum)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.DurationScale` (enum)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Mode` (enum)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.QualityPreset` (enum)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source` (enum)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source.List` (enum)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request.CreateHeaders` (struct)
- `ElevenLabsContracts3.V1.Studio.Podcasts.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Interface` (protocol)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request` (enum)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.ConvertQuery` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.Interface` (protocol)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.Request` (enum)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.Request.Stream` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.Stream.Part` (typealias)
- `ElevenLabsContracts3.V1.Studio.Projects.Interface` (protocol)
- `ElevenLabsContracts3.V1.Studio.Projects.MutedTracks` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.MutedTracks.Interface` (protocol)
- `ElevenLabsContracts3.V1.Studio.Projects.Request` (enum)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Content` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Content.Values` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.ConvertQuery` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.Fiction` (enum)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.QualityPreset` (enum)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.SourceType` (enum)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.TargetAudience` (enum)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.GetQuery` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.PronunciationDictionaries` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Snapshots` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Interface` (protocol)
- `ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Request` (enum)
- `ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Request.Stream` (struct)
- `ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Stream.Part` (typealias)
- `ElevenLabsContracts3.V1.TextToDialogue` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToDialogue.Request` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.Request.Create` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.Request.Create.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.Request.CreateQuery` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.Create.Part` (typealias)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.Request` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.Create` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.Create.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.CreateQuery` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Create.Part` (typealias)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Request` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Request.Create` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Request.Create.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Request.CreateQuery` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Request` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Request.Create` (struct)
- `ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Request.Create.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Request.CreateQuery` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToSpeech.Request` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Request.Convert` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Request.Convert.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.Run.Part` (typealias)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Create.Part` (typealias)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Request` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Request.Create` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Request.Create.ApplyTextNormalization` (enum)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Request.CreateQuery` (struct)
- `ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.TextToVoice` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.CreatePreviews` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request` (enum)
- `ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.Create` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.TextToVoice.Design` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.Design.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToVoice.Design.Request` (enum)
- `ElevenLabsContracts3.V1.TextToVoice.Design.Request.Create` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.Design.Request.Create.ModelId` (enum)
- `ElevenLabsContracts3.V1.TextToVoice.Design.Request.CreateQuery` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.Design.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.TextToVoice.Interface` (protocol)
- `ElevenLabsContracts3.V1.TextToVoice.Request` (enum)
- `ElevenLabsContracts3.V1.TextToVoice.Request.Create` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.Request.Remix` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.Request.Remix.ModelId` (enum)
- `ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.TextToVoice.Stream` (struct)
- `ElevenLabsContracts3.V1.TextToVoice.Stream.Get.Part` (typealias)
- `ElevenLabsContracts3.V1.TextToVoice.Stream.Interface` (protocol)
- `ElevenLabsContracts3.V1.User` (struct)
- `ElevenLabsContracts3.V1.User.Interface` (protocol)
- `ElevenLabsContracts3.V1.User.Request` (enum)
- `ElevenLabsContracts3.V1.User.Request.GetQuery` (struct)
- `ElevenLabsContracts3.V1.User.Subscription` (struct)
- `ElevenLabsContracts3.V1.User.Subscription.Interface` (protocol)
- `ElevenLabsContracts3.V1.VoiceChanger` (struct)
- `ElevenLabsContracts3.V1.VoiceChanger.Interface` (protocol)
- `ElevenLabsContracts3.V1.VoiceChanger.Request` (enum)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Convert` (struct)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values` (struct)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.FileFormat` (enum)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.TargetAccent` (enum)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.VoiceChangerMode` (enum)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery` (struct)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Stream` (struct)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values` (struct)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.FileFormat` (enum)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.TargetAccent` (enum)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.VoiceChangerMode` (enum)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery` (struct)
- `ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery.OutputFormat` (enum)
- `ElevenLabsContracts3.V1.VoiceChanger.Stream.Part` (typealias)
- `ElevenLabsContracts3.V1.Voices` (struct)
- `ElevenLabsContracts3.V1.Voices.Accents` (struct)
- `ElevenLabsContracts3.V1.Voices.Accents.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Accents.Request` (enum)
- `ElevenLabsContracts3.V1.Voices.Accents.Request.GetQuery` (struct)
- `ElevenLabsContracts3.V1.Voices.Add` (struct)
- `ElevenLabsContracts3.V1.Voices.Add.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Add.Request` (enum)
- `ElevenLabsContracts3.V1.Voices.Add.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Voices.Add.Request.Create.Values` (struct)
- `ElevenLabsContracts3.V1.Voices.Add.Request.Create.Values.Labels` (enum)
- `ElevenLabsContracts3.V1.Voices.Add.Request.Share` (struct)
- `ElevenLabsContracts3.V1.Voices.Collections` (struct)
- `ElevenLabsContracts3.V1.Voices.Collections.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Collections.Request` (enum)
- `ElevenLabsContracts3.V1.Voices.Collections.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Voices.Collections.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Voices.Collections.Voice` (struct)
- `ElevenLabsContracts3.V1.Voices.Collections.Voice.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Pvc` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Captcha` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Request` (enum)
- `ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Request.Create.Values` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Pvc.Request` (enum)
- `ElevenLabsContracts3.V1.Voices.Pvc.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Request.Train` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Request.Verification` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Request.Verification.Values` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Request` (enum)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Request.GetQuery` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request` (enum)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Create.Values` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Update` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Audio` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Audio.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Waveform` (struct)
- `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Waveform.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Request` (enum)
- `ElevenLabsContracts3.V1.Voices.Request.Edit` (struct)
- `ElevenLabsContracts3.V1.Voices.Request.Edit.Values` (struct)
- `ElevenLabsContracts3.V1.Voices.Request.Edit.Values.Labels` (enum)
- `ElevenLabsContracts3.V1.Voices.Request.GetQuery` (struct)
- `ElevenLabsContracts3.V1.Voices.Request.ListQuery` (struct)
- `ElevenLabsContracts3.V1.Voices.Request.ReplicateToIsolatedEnvironment` (struct)
- `ElevenLabsContracts3.V1.Voices.Samples` (struct)
- `ElevenLabsContracts3.V1.Voices.Samples.Audio` (struct)
- `ElevenLabsContracts3.V1.Voices.Samples.Audio.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Samples.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Settings` (struct)
- `ElevenLabsContracts3.V1.Voices.Settings.Default` (struct)
- `ElevenLabsContracts3.V1.Voices.Settings.Default.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Settings.Edit` (struct)
- `ElevenLabsContracts3.V1.Voices.Settings.Edit.Interface` (protocol)
- `ElevenLabsContracts3.V1.Voices.Settings.Edit.Request` (enum)
- `ElevenLabsContracts3.V1.Voices.Settings.Edit.Request.Create` (struct)
- `ElevenLabsContracts3.V1.Voices.Settings.Interface` (protocol)

### ElevenLabs_Contracts_4

- `ElevenLabsContracts4` (enum)
- `ElevenLabsContracts4.V1` (enum)
- `ElevenLabsContracts4.V1.ContentProvenance` (struct)
- `ElevenLabsContracts4.V1.ContentProvenance.Interface` (protocol)
- `ElevenLabsContracts4.V1.ContentProvenance.Watermark` (struct)
- `ElevenLabsContracts4.V1.ContentProvenance.Watermark.Interface` (protocol)
- `ElevenLabsContracts4.V1.ContentProvenance.Watermark.Request` (enum)
- `ElevenLabsContracts4.V1.ContentProvenance.Watermark.Request.Create` (struct)
- `ElevenLabsContracts4.V1.ContentProvenance.Watermark.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.ForcedAlignment` (struct)
- `ElevenLabsContracts4.V1.ForcedAlignment.Interface` (protocol)
- `ElevenLabsContracts4.V1.ForcedAlignment.Request` (enum)
- `ElevenLabsContracts4.V1.ForcedAlignment.Request.Create` (struct)
- `ElevenLabsContracts4.V1.ForcedAlignment.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.Lipsync` (struct)
- `ElevenLabsContracts4.V1.Lipsync.Interface` (protocol)
- `ElevenLabsContracts4.V1.Lipsync.Request` (enum)
- `ElevenLabsContracts4.V1.Lipsync.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Lipsync.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.Lipsync.Request.Create.Values.ModelId` (enum)
- `ElevenLabsContracts4.V1.Models` (struct)
- `ElevenLabsContracts4.V1.Models.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music.Detailed.Reply` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Reply.CreateHeaders` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Reply.CreateHeaders.Values` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Request` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Request.Create.CompositionPlan` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Request.Create.GenerationMode` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelId` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelStylePrefix` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Create.Part` (typealias)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Reply` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Reply.CreateHeaders` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Reply.CreateHeaders.Values` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Request` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create.CompositionPlan` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create.GenerationMode` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create.ModelId` (enum)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts4.V1.Music.Finetunes` (struct)
- `ElevenLabsContracts4.V1.Music.Finetunes.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request` (enum)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.ModelId` (enum)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.Visibility` (enum)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.CreatedBy` (enum)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Sort` (enum)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Visibility` (enum)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.Update` (struct)
- `ElevenLabsContracts4.V1.Music.Finetunes.Request.Update.Visibility` (enum)
- `ElevenLabsContracts4.V1.Music.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music.Plan` (struct)
- `ElevenLabsContracts4.V1.Music.Plan.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music.Plan.Reply` (enum)
- `ElevenLabsContracts4.V1.Music.Plan.Reply.Create` (enum)
- `ElevenLabsContracts4.V1.Music.Plan.Request` (enum)
- `ElevenLabsContracts4.V1.Music.Plan.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Music.Plan.Request.Create.ModelId` (enum)
- `ElevenLabsContracts4.V1.Music.Plan.Request.Create.SourceCompositionPlan` (enum)
- `ElevenLabsContracts4.V1.Music.Plan.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.Music.Reply` (enum)
- `ElevenLabsContracts4.V1.Music.Reply.CreateHeaders` (struct)
- `ElevenLabsContracts4.V1.Music.Reply.CreateHeaders.Values` (struct)
- `ElevenLabsContracts4.V1.Music.Request` (enum)
- `ElevenLabsContracts4.V1.Music.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Music.Request.Create.CompositionPlan` (enum)
- `ElevenLabsContracts4.V1.Music.Request.Create.GenerationMode` (enum)
- `ElevenLabsContracts4.V1.Music.Request.Create.ModelId` (enum)
- `ElevenLabsContracts4.V1.Music.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.Music.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts4.V1.Music.StemSeparation` (struct)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Reply` (enum)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Reply.CreateHeaders` (struct)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Reply.CreateHeaders.Values` (struct)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Request` (enum)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values.StemVariationId` (enum)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts4.V1.Music.Stream` (struct)
- `ElevenLabsContracts4.V1.Music.Stream.Create.Part` (typealias)
- `ElevenLabsContracts4.V1.Music.Stream.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music.Stream.Reply` (enum)
- `ElevenLabsContracts4.V1.Music.Stream.Reply.CreateHeaders` (struct)
- `ElevenLabsContracts4.V1.Music.Stream.Reply.CreateHeaders.Values` (struct)
- `ElevenLabsContracts4.V1.Music.Stream.Request` (enum)
- `ElevenLabsContracts4.V1.Music.Stream.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Music.Stream.Request.Create.CompositionPlan` (enum)
- `ElevenLabsContracts4.V1.Music.Stream.Request.Create.GenerationMode` (enum)
- `ElevenLabsContracts4.V1.Music.Stream.Request.Create.ModelId` (enum)
- `ElevenLabsContracts4.V1.Music.Stream.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.Music.Stream.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts4.V1.Music.Upload` (struct)
- `ElevenLabsContracts4.V1.Music.Upload.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music.Upload.Request` (enum)
- `ElevenLabsContracts4.V1.Music.Upload.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan` (enum)
- `ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan.Choice` (enum)
- `ElevenLabsContracts4.V1.Music.VideoToMusic` (struct)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Interface` (protocol)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Reply` (enum)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Reply.CreateHeaders` (struct)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Reply.CreateHeaders.Values` (struct)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Request` (enum)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.Values.ModelId` (enum)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery.OutputFormat` (enum)
- `ElevenLabsContracts4.V1.Productions` (struct)
- `ElevenLabsContracts4.V1.Productions.Interface` (protocol)
- `ElevenLabsContracts4.V1.Productions.Orders` (struct)
- `ElevenLabsContracts4.V1.Productions.Orders.Deliverables` (struct)
- `ElevenLabsContracts4.V1.Productions.Orders.Deliverables.Interface` (protocol)
- `ElevenLabsContracts4.V1.Productions.Orders.Interface` (protocol)
- `ElevenLabsContracts4.V1.Productions.Orders.Items` (struct)
- `ElevenLabsContracts4.V1.Productions.Orders.Items.Interface` (protocol)
- `ElevenLabsContracts4.V1.Productions.Orders.Items.Request` (enum)
- `ElevenLabsContracts4.V1.Productions.Orders.Items.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Productions.Orders.Languages` (struct)
- `ElevenLabsContracts4.V1.Productions.Orders.Languages.Interface` (protocol)
- `ElevenLabsContracts4.V1.Productions.Orders.Media` (struct)
- `ElevenLabsContracts4.V1.Productions.Orders.Media.Interface` (protocol)
- `ElevenLabsContracts4.V1.Productions.Orders.Media.Request` (enum)
- `ElevenLabsContracts4.V1.Productions.Orders.Media.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Productions.Orders.Media.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.Productions.Orders.Request` (enum)
- `ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts4.V1.Productions.Orders.Request.Update` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Interface` (protocol)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.Values.WorkspaceAccess` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Interface` (protocol)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.Rules` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.WorkspaceAccess` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Download` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Interface` (protocol)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply.GetHeaders` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply.GetHeaders.Values` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Interface` (protocol)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Request` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules.Rules` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery.Sort` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Request.RemoveRules` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules` (struct)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules.Rules` (enum)
- `ElevenLabsContracts4.V1.PronunciationDictionaries.Request.Update` (struct)
- `ElevenLabsContracts4.V1.ServiceAccounts` (struct)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys` (struct)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Interface` (protocol)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create` (struct)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions.List` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update` (struct)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps.Choice` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit.Choice` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit.Choice` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix.Choice` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.IsEnabled` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit.Choice` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.Choice` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.List` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed.Choice` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit.Choice` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.Interface` (protocol)
- `ElevenLabsContracts4.V1.ServiceAccounts.Request` (enum)
- `ElevenLabsContracts4.V1.ServiceAccounts.Request.Create` (struct)
- `ElevenLabsContracts4.V1.SharedVoices` (struct)
- `ElevenLabsContracts4.V1.SharedVoices.Interface` (protocol)
- `ElevenLabsContracts4.V1.SharedVoices.Request` (enum)
- `ElevenLabsContracts4.V1.SharedVoices.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.SimilarVoices` (struct)
- `ElevenLabsContracts4.V1.SimilarVoices.Interface` (protocol)
- `ElevenLabsContracts4.V1.SimilarVoices.Request` (enum)
- `ElevenLabsContracts4.V1.SimilarVoices.Request.Create` (struct)
- `ElevenLabsContracts4.V1.SimilarVoices.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.SimilarVoices.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.SingleUseToken` (struct)
- `ElevenLabsContracts4.V1.SingleUseToken.Interface` (protocol)
- `ElevenLabsContracts4.V1.SingleUseToken.Request` (enum)
- `ElevenLabsContracts4.V1.SingleUseToken.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.SpeechEngine` (struct)
- `ElevenLabsContracts4.V1.SpeechEngine.Interface` (protocol)
- `ElevenLabsContracts4.V1.SpeechEngine.Request` (enum)
- `ElevenLabsContracts4.V1.SpeechEngine.Request.Create` (struct)
- `ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts4.V1.SpeechEngine.Request.Update` (struct)
- `ElevenLabsContracts4.V1.SpeechToText` (struct)
- `ElevenLabsContracts4.V1.SpeechToText.Interface` (protocol)
- `ElevenLabsContracts4.V1.SpeechToText.Reply` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Reply.Create` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Request` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Request.Create` (struct)
- `ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values` (struct)
- `ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityDetection` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityRedaction` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.FileFormat` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.MultichannelOutputStyle` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.NumbersFormat` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.TimestampsGranularity` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.WebhookMetadata` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.SpeechToText.Transcripts` (struct)
- `ElevenLabsContracts4.V1.SpeechToText.Transcripts.Interface` (protocol)
- `ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get` (struct)
- `ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get.AudioDurationSecs` (enum)
- `ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get.EditedTranscript` (enum)
- `ElevenLabsContracts4.V1.Support` (struct)
- `ElevenLabsContracts4.V1.Support.Interface` (protocol)
- `ElevenLabsContracts4.V1.Support.Requesters` (struct)
- `ElevenLabsContracts4.V1.Support.Requesters.Interface` (protocol)
- `ElevenLabsContracts4.V1.Support.Requesters.Request` (enum)
- `ElevenLabsContracts4.V1.Support.Requesters.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.Support.Requesters.Sync` (struct)
- `ElevenLabsContracts4.V1.Support.Requesters.Sync.Interface` (protocol)
- `ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack` (struct)
- `ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Interface` (protocol)
- `ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Request` (enum)
- `ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Support.SlaPolicies` (struct)
- `ElevenLabsContracts4.V1.Support.SlaPolicies.Interface` (protocol)
- `ElevenLabsContracts4.V1.Support.SlaPolicies.Request` (enum)
- `ElevenLabsContracts4.V1.Support.SlaPolicies.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Support.SlaPolicies.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.Support.SlaPolicies.Request.Update` (struct)
- `ElevenLabsContracts4.V1.Support.Tags` (struct)
- `ElevenLabsContracts4.V1.Support.Tags.Interface` (protocol)
- `ElevenLabsContracts4.V1.Support.Tags.Request` (enum)
- `ElevenLabsContracts4.V1.Support.Tags.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Support.Tags.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.Support.Tags.Request.Update` (struct)
- `ElevenLabsContracts4.V1.Support.Tickets` (struct)
- `ElevenLabsContracts4.V1.Support.Tickets.Interface` (protocol)
- `ElevenLabsContracts4.V1.Support.Tickets.Request` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Assignee` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Author` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Priority` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Requester` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Create.SecondaryAssignee` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.DeadlineStatus` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Priority` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SlaStatus` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortBy` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortDirection` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Messages` (struct)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Author` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Status` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Visibility` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Update` (struct)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Assignee` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Priority` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Update.SecondaryAssignee` (enum)
- `ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Status` (enum)
- `ElevenLabsContracts4.V1.Usage` (struct)
- `ElevenLabsContracts4.V1.Usage.CharacterStats` (struct)
- `ElevenLabsContracts4.V1.Usage.CharacterStats.Interface` (protocol)
- `ElevenLabsContracts4.V1.Usage.CharacterStats.Request` (enum)
- `ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery` (struct)
- `ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.AggregationInterval` (enum)
- `ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.BreakdownType` (enum)
- `ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.Metric` (enum)
- `ElevenLabsContracts4.V1.Usage.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace` (struct)
- `ElevenLabsContracts4.V1.Workspace.Analytics` (struct)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Query` (struct)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Query.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime` (struct)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create.GroupBy` (enum)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Requests` (struct)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create.Sort` (enum)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Usage` (struct)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create.GroupBy` (enum)
- `ElevenLabsContracts4.V1.Workspace.AuditLogs` (struct)
- `ElevenLabsContracts4.V1.Workspace.AuditLogs.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.AuditLogs.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ActivityName` (enum)
- `ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ClassName` (enum)
- `ElevenLabsContracts4.V1.Workspace.AuthConnections` (struct)
- `ElevenLabsContracts4.V1.Workspace.AuthConnections.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply` (enum)
- `ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply.Create` (enum)
- `ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply.Update` (enum)
- `ElevenLabsContracts4.V1.Workspace.AuthConnections.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.CreateBody` (enum)
- `ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.UpdateBody` (enum)
- `ElevenLabsContracts4.V1.Workspace.Groups` (struct)
- `ElevenLabsContracts4.V1.Workspace.Groups.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Groups.Members` (struct)
- `ElevenLabsContracts4.V1.Workspace.Groups.Members.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove` (struct)
- `ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Workspace.Groups.Members.RequestValues` (enum)
- `ElevenLabsContracts4.V1.Workspace.Groups.Members.RequestValues.CallAsFunction` (struct)
- `ElevenLabsContracts4.V1.Workspace.Groups.Search` (struct)
- `ElevenLabsContracts4.V1.Workspace.Groups.Search.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Groups.Search.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Groups.Search.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit` (struct)
- `ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace` (struct)
- `ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace.UsageLimit` (enum)
- `ElevenLabsContracts4.V1.Workspace.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Invites` (struct)
- `ElevenLabsContracts4.V1.Workspace.Invites.Add` (struct)
- `ElevenLabsContracts4.V1.Workspace.Invites.Add.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Invites.Add.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create.SeatType` (enum)
- `ElevenLabsContracts4.V1.Workspace.Invites.AddBulk` (struct)
- `ElevenLabsContracts4.V1.Workspace.Invites.AddBulk.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Invites.AddBulk.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Invites.AddBulk.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Workspace.Invites.AddBulk.Request.Create.SeatType` (enum)
- `ElevenLabsContracts4.V1.Workspace.Invites.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Invites.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Invites.Request.Delete` (struct)
- `ElevenLabsContracts4.V1.Workspace.Members` (struct)
- `ElevenLabsContracts4.V1.Workspace.Members.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Members.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Members.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceRole` (enum)
- `ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceSeatType` (enum)
- `ElevenLabsContracts4.V1.Workspace.Members.UsageLimit` (struct)
- `ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Request.Replace` (struct)
- `ElevenLabsContracts4.V1.Workspace.Resources` (struct)
- `ElevenLabsContracts4.V1.Workspace.Resources.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Resources.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery` (struct)
- `ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery.ResourceType` (enum)
- `ElevenLabsContracts4.V1.Workspace.Resources.Request.Share` (struct)
- `ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.ResourceType` (enum)
- `ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.Role` (enum)
- `ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare` (struct)
- `ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare.ResourceType` (enum)
- `ElevenLabsContracts4.V1.Workspace.Webhooks` (struct)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Deliveries` (struct)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Deliveries.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Request` (enum)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Request.ListQuery` (struct)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test` (struct)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test.WebhookType` (enum)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update` (struct)
- `ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update.Events` (enum)
- `ElevenLabsContracts4.V1.Workspaces` (struct)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys` (struct)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable` (struct)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Request` (enum)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Request.CreateQuery` (struct)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling` (struct)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Interface` (protocol)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Request` (enum)
- `ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Request.Create` (struct)
- `ElevenLabsContracts4.V1.Workspaces.Interface` (protocol)

### ElevenLabs_Contracts_5

- `ElevenLabsContracts5` (enum)
- `ElevenLabsContracts5.V1` (enum)
- `ElevenLabsContracts5.V1.Assets` (struct)
- `ElevenLabsContracts5.V1.Assets.Interface` (protocol)
- `ElevenLabsContracts5.V1.Assets.Request` (enum)
- `ElevenLabsContracts5.V1.Assets.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Assets.Request.Create.Values` (struct)
- `ElevenLabsContracts5.V1.Assets.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Flows` (struct)
- `ElevenLabsContracts5.V1.Flows.Image` (struct)
- `ElevenLabsContracts5.V1.Flows.Image.Interface` (protocol)
- `ElevenLabsContracts5.V1.Flows.Image.Request` (enum)
- `ElevenLabsContracts5.V1.Flows.Image.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Flows.Image.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts5.V1.Flows.Interface` (protocol)
- `ElevenLabsContracts5.V1.Flows.Templates` (struct)
- `ElevenLabsContracts5.V1.Flows.Templates.Interface` (protocol)
- `ElevenLabsContracts5.V1.Flows.Templates.Request` (enum)
- `ElevenLabsContracts5.V1.Flows.Templates.Request.GetQuery` (struct)
- `ElevenLabsContracts5.V1.Flows.Templates.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Flows.Templates.Runs` (struct)
- `ElevenLabsContracts5.V1.Flows.Templates.Runs.Interface` (protocol)
- `ElevenLabsContracts5.V1.Flows.Templates.Runs.Request` (enum)
- `ElevenLabsContracts5.V1.Flows.Templates.Runs.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Flows.Templates.Runs.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Flows.TextToSpeech` (struct)
- `ElevenLabsContracts5.V1.Flows.TextToSpeech.Interface` (protocol)
- `ElevenLabsContracts5.V1.Flows.TextToSpeech.Request` (enum)
- `ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts5.V1.Flows.Video` (struct)
- `ElevenLabsContracts5.V1.Flows.Video.Interface` (protocol)
- `ElevenLabsContracts5.V1.Flows.Video.Request` (enum)
- `ElevenLabsContracts5.V1.Flows.Video.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Flows.Video.Request.ListQuery.Status` (enum)
- `ElevenLabsContracts5.V1.Reception` (struct)
- `ElevenLabsContracts5.V1.Reception.AgentInfo` (struct)
- `ElevenLabsContracts5.V1.Reception.AgentInfo.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.AgentInfo.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.AgentInfo.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.AgentInfo.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.AgentInfo.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.AgentInfo.Request.Replace.Currency` (enum)
- `ElevenLabsContracts5.V1.Reception.AgentInfo.Request.Replace.ToolCallSound` (enum)
- `ElevenLabsContracts5.V1.Reception.AgentInfo.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.AgentInfo.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Assets.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Assets.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Conversations` (struct)
- `ElevenLabsContracts5.V1.Reception.Conversations.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Conversations.Recording` (struct)
- `ElevenLabsContracts5.V1.Reception.Conversations.Recording.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Conversations.Recording.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Conversations.Recording.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Conversations.Recording.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Conversations.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Conversations.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Conversations.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Conversations.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Conversations.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Conversations.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ActivateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ActivateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.Update` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.UpdateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.UpdateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create.Priority` (enum)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace.Priority` (enum)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.HolidayType` (enum)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.TimeOffType` (enum)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery.TimeOffType` (enum)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.HolidayType` (enum)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.TimeOffType` (enum)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Holidays.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.Create.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Locations.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Locations.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create.NumberType` (enum)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Update` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.UpdateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.UpdateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Products` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Products.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Products.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.Create.AllowedFulfillmentTypes` (enum)
- `ElevenLabsContracts5.V1.Reception.Products.Request.Create.PricingMode` (enum)
- `ElevenLabsContracts5.V1.Reception.Products.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.Replace.AllowedFulfillmentTypes` (enum)
- `ElevenLabsContracts5.V1.Reception.Products.Request.Replace.PricingMode` (enum)
- `ElevenLabsContracts5.V1.Reception.Products.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Stock` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Request.Update` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Request.UpdateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Products.Stock.Request.UpdateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.PronunciationRules` (struct)
- `ElevenLabsContracts5.V1.Reception.PronunciationRules.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.PronunciationRules.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Billing` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Billing.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Billing.Upcoming` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Billing.Upcoming.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace.Language` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.TierLadder` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.TierLadder.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery.Language` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Body` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Closing` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.CtaLabel` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Greeting` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Heading` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Intro` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Subject` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery.Language` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery.Language` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request.GetQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create.Vertical` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery.Sort` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Update` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.CancelDowngrade` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.CancelDowngrade.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create.BillingPeriod` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update.BillingPeriod` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Restore` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Restore.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create.Role` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Members` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Members.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request.GetQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Services` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Services.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.Kind` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.PricingMode` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.ServiceLocation` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.Create.Kind` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.Create.PricingMode` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.Create.ServiceLocation` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery.Kind` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.Replace.Kind` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.Replace.PricingMode` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.Replace.ServiceLocation` (enum)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Services.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Staff.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.GetHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.GetHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.Replace` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.ReplaceHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Staff.Request.ReplaceHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Team` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Team.Invites` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create.Role` (enum)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request.CreateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request.CreateHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Delete` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Invites.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Members` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Interface` (protocol)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Request` (enum)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Request.DeleteHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Request.DeleteHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Request.ListHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Request.ListHeaders.Values` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update.Role` (enum)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Request.UpdateHeaders` (struct)
- `ElevenLabsContracts5.V1.Reception.Team.Members.Request.UpdateHeaders.Values` (struct)

### ElevenLabs_Contracts_6

- `ElevenLabsContracts6` (enum)
- `ElevenLabsContracts6.V1` (enum)
- `ElevenLabsContracts6.V1.Convai` (struct)
- `ElevenLabsContracts6.V1.Convai.Agent` (typealias)
- `ElevenLabsContracts6.V1.Convai.AgentTesting` (typealias)
- `ElevenLabsContracts6.V1.Convai.Agents` (typealias)
- `ElevenLabsContracts6.V1.Convai.AnalysisItems` (typealias)
- `ElevenLabsContracts6.V1.Convai.Analytics` (typealias)
- `ElevenLabsContracts6.V1.Convai.BatchCalling` (typealias)
- `ElevenLabsContracts6.V1.Convai.Conversation` (typealias)
- `ElevenLabsContracts6.V1.Convai.Conversations` (typealias)
- `ElevenLabsContracts6.V1.Convai.EnvironmentVariables` (typealias)
- `ElevenLabsContracts6.V1.Convai.Environments` (typealias)
- `ElevenLabsContracts6.V1.Convai.Exotel` (typealias)
- `ElevenLabsContracts6.V1.Convai.Interface` (protocol)
- `ElevenLabsContracts6.V1.Convai.Issues` (typealias)
- `ElevenLabsContracts6.V1.Convai.KnowledgeBase` (typealias)
- `ElevenLabsContracts6.V1.Convai.Llm` (typealias)
- `ElevenLabsContracts6.V1.Convai.LlmUsage` (typealias)
- `ElevenLabsContracts6.V1.Convai.McpServers` (typealias)
- `ElevenLabsContracts6.V1.Convai.OutboundCampaigns` (typealias)
- `ElevenLabsContracts6.V1.Convai.PhoneNumbers` (typealias)
- `ElevenLabsContracts6.V1.Convai.Realtime` (typealias)
- `ElevenLabsContracts6.V1.Convai.Secrets` (typealias)
- `ElevenLabsContracts6.V1.Convai.Settings` (typealias)
- `ElevenLabsContracts6.V1.Convai.SipTrunk` (typealias)
- `ElevenLabsContracts6.V1.Convai.Tags` (typealias)
- `ElevenLabsContracts6.V1.Convai.TestInvocations` (typealias)
- `ElevenLabsContracts6.V1.Convai.Tools` (typealias)
- `ElevenLabsContracts6.V1.Convai.TriageTickets` (typealias)
- `ElevenLabsContracts6.V1.Convai.Twilio` (typealias)
- `ElevenLabsContracts6.V1.Convai.Users` (typealias)
- `ElevenLabsContracts6.V1.Convai.V2` (typealias)
- `ElevenLabsContracts6.V1.Convai.Whatsapp` (typealias)
- `ElevenLabsContracts6.V1.Convai.WhatsappAccounts` (typealias)

### ElevenLabs_Test_Support

- `ElevenLabsContracts.API.Laws` (enum)

### ElevenLabs_Types

- `ElevenLabs.Failure` (enum)
- `ElevenLabs.Failure.Refusal` (struct)
- `ElevenLabs.Failure.Refusal.Body` (typealias)
- `ElevenLabs.Failure.Refusal.Buffer` (typealias)
- `ElevenLabs.Failure.Refusal.Failure` (typealias)
- `ElevenLabs.Failure.Refusal.Input` (typealias)
- `ElevenLabs.Failure.Refusal.Output` (typealias)
- `ElevenLabs.MergePreviewResponseModel` (struct)
- `ElevenLabs.MergePreviewResponseModel.PhoneNumbers` (enum)

### ElevenLabs_Types_1

- `ElevenLabs` (enum)
- `ElevenLabs.ASRConversationalConfig` (struct)
- `ElevenLabs.ASRConversationalConfig.Provider` (enum)
- `ElevenLabs.ASRConversationalConfig.Quality` (enum)
- `ElevenLabs.ASRConversationalConfig.UserInputAudioFormat` (enum)
- `ElevenLabs.ASRConversationalConfigOverride` (struct)
- `ElevenLabs.ASRConversationalConfigOverrideConfig` (struct)
- `ElevenLabs.ASRConversationalConfigWorkflowOverride` (struct)
- `ElevenLabs.ASRConversationalConfigWorkflowOverride.Provider` (enum)
- `ElevenLabs.ASRConversationalConfigWorkflowOverride.UserInputAudioFormat` (enum)
- `ElevenLabs.ASTBooleanNodeInput` (struct)
- `ElevenLabs.ASTBooleanNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTBooleanNodeOutput` (struct)
- `ElevenLabs.ASTBooleanNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTDynamicVariableNodeInput` (struct)
- `ElevenLabs.ASTDynamicVariableNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTDynamicVariableNodeOutput` (struct)
- `ElevenLabs.ASTDynamicVariableNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTNullNodeInput` (struct)
- `ElevenLabs.ASTNullNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTNullNodeOutput` (struct)
- `ElevenLabs.ASTNullNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTNumberNodeInput` (struct)
- `ElevenLabs.ASTNumberNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTNumberNodeInput.Value` (enum)
- `ElevenLabs.ASTNumberNodeOutput` (struct)
- `ElevenLabs.ASTNumberNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTNumberNodeOutput.Value` (enum)
- `ElevenLabs.ASTStringNodeInput` (struct)
- `ElevenLabs.ASTStringNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTStringNodeOutput` (struct)
- `ElevenLabs.ASTStringNodeOutput.TypeValue` (enum)
- `ElevenLabs.AddPronunciationDictionaryResponseModel` (struct)
- `ElevenLabs.AddPronunciationDictionaryResponseModel.PermissionOnResource` (enum)
- `ElevenLabs.AddVoiceResponseModel` (struct)
- `ElevenLabs.AddVoiceToUserVoiceCollectionResponseModel` (struct)
- `ElevenLabs.AddWorkspaceGroupMemberResponseModel` (struct)
- `ElevenLabs.AddWorkspaceInviteResponseModel` (struct)
- `ElevenLabs.AdditionalFormatResponseModel` (struct)
- `ElevenLabs.AgentBranchBasicInfo` (struct)
- `ElevenLabs.AgentCallLimits` (struct)
- `ElevenLabs.AgentChatResponsePartClientEventData` (struct)
- `ElevenLabs.AgentChatResponsePartClientEventData.TypeValue` (enum)
- `ElevenLabs.AgentDeploymentPercentageStrategy` (struct)
- `ElevenLabs.AgentDeploymentPercentageStrategy.TypeValue` (enum)
- `ElevenLabs.AgentDeploymentResponse` (struct)
- `ElevenLabs.AgentFailureResponseExample` (struct)
- `ElevenLabs.AgentFailureResponseExample.TypeValue` (enum)
- `ElevenLabs.AgentHoldAudioConfig` (struct)
- `ElevenLabs.AgentMessagesOverrides` (struct)
- `ElevenLabs.AgentMessagesOverrides.Llm` (enum)
- `ElevenLabs.AgentMetadata` (struct)
- `ElevenLabs.AgentMetadataDBModel` (struct)
- `ElevenLabs.AgentMetadataDBModel.CreatedFrom` (enum)
- `ElevenLabs.AgentMetadataDBModel.LastUpdatedFrom` (enum)
- `ElevenLabs.AgentMetadataResponseModel` (struct)
- `ElevenLabs.AgentOutputError` (struct)
- `ElevenLabs.AgentReasoningResponsePartClientEventData` (struct)
- `ElevenLabs.AgentReasoningResponsePartClientEventData.TypeValue` (enum)
- `ElevenLabs.AgentResponseAttachment` (struct)
- `ElevenLabs.AgentResponseMetadataClientEventData` (struct)
- `ElevenLabs.AgentRule` (struct)
- `ElevenLabs.AgentRule.Priority` (enum)
- `ElevenLabs.AgentSuccessfulResponseExample` (struct)
- `ElevenLabs.AgentSuccessfulResponseExample.TypeValue` (enum)
- `ElevenLabs.AgentTestFolderPathSegmentResponseModel` (struct)
- `ElevenLabs.AgentToolRequestClientEventData` (struct)
- `ElevenLabs.AgentToolResponseClientEventData` (struct)
- `ElevenLabs.AgentToolResponseClientEventData.Status` (enum)
- `ElevenLabs.AgentToolResponseFullPayloadClientEventData` (struct)
- `ElevenLabs.AgentToolResponseFullPayloadClientEventData.Status` (enum)
- `ElevenLabs.AgentTransferInput` (struct)
- `ElevenLabs.AgentTransferOutput` (struct)
- `ElevenLabs.AgentVersionParents` (struct)
- `ElevenLabs.AlertingIntegrationNotifier` (struct)
- `ElevenLabs.AlertingIntegrationNotifier.IntegrationType` (enum)
- `ElevenLabs.AlertingIntegrationNotifierResponse` (struct)
- `ElevenLabs.AlertingIntegrationNotifierResponse.IntegrationType` (enum)
- `ElevenLabs.AlertingMonitorConfig` (struct)
- `ElevenLabs.AlertingWebhookNotifier` (struct)
- `ElevenLabs.AlertingWebhookNotifier.TypeValue` (enum)
- `ElevenLabs.AlertingWebhookNotifierResponse` (struct)
- `ElevenLabs.AlertingWebhookNotifierResponse.TypeValue` (enum)
- `ElevenLabs.AllowedValues` (struct)
- `ElevenLabs.AllowlistItem` (struct)
- `ElevenLabs.Alternatives` (struct)
- `ElevenLabs.Alternatives.Buffer` (typealias)
- `ElevenLabs.Alternatives.Failure` (typealias)
- `ElevenLabs.Alternatives.Input` (typealias)
- `ElevenLabs.AnalysisItemAttachmentDestination` (struct)
- `ElevenLabs.AnalysisItemAttachmentResultData` (struct)
- `ElevenLabs.AnalysisItemAttachmentResultData.Action` (enum)
- `ElevenLabs.AnalysisRunSnapshot` (struct)
- `ElevenLabs.AnalysisRunningTotal` (struct)
- `ElevenLabs.AnswerKnowledgeGapParams` (struct)
- `ElevenLabs.AnswerKnowledgeGapParams.SmbToolType` (enum)
- `ElevenLabs.AssetResponse` (struct)
- `ElevenLabs.AssetTranscriptionData` (struct)
- `ElevenLabs.AssignableUserResponseModel` (struct)
- `ElevenLabs.AttachedSystemDataCollectionRef` (struct)
- `ElevenLabs.AttachedSystemDataCollectionRef.AnalysisItemId` (enum)
- `ElevenLabs.AttachedSystemDataCollectionRef.Scope` (enum)
- `ElevenLabs.AttachedSystemDataCollectionRef.Source` (enum)
- `ElevenLabs.AttachedSystemEvaluationRef` (struct)
- `ElevenLabs.AttachedSystemEvaluationRef.AnalysisItemId` (enum)
- `ElevenLabs.AttachedSystemEvaluationRef.Scope` (enum)
- `ElevenLabs.AttachedSystemEvaluationRef.Source` (enum)
- `ElevenLabs.AttachedTestModel` (struct)
- `ElevenLabs.AttachedUserDataCollectionRef` (struct)
- `ElevenLabs.AttachedUserDataCollectionRef.Scope` (enum)
- `ElevenLabs.AttachedUserDataCollectionRef.Source` (enum)
- `ElevenLabs.AttachedUserEvaluationRef` (struct)
- `ElevenLabs.AttachedUserEvaluationRef.Scope` (enum)
- `ElevenLabs.AttachedUserEvaluationRef.Source` (enum)
- `ElevenLabs.AttentionView` (struct)
- `ElevenLabs.AttentionView.Status` (enum)
- `ElevenLabs.AudioEffectsBackgroundNoiseResponseModel` (struct)
- `ElevenLabs.AudioEffectsEnvironmentResponseModel` (struct)
- `ElevenLabs.AudioEffectsFilterPresetResponseModel` (struct)
- `ElevenLabs.AudioIsolationHistoryItemResponseModel` (struct)
- `ElevenLabs.AudioKeyMoment` (struct)
- `ElevenLabs.AudioNativeCreateProjectResponseModel` (struct)
- `ElevenLabs.AudioNativeEditContentResponseModel` (struct)
- `ElevenLabs.AudioNativeProjectSettingsResponseModel` (struct)
- `ElevenLabs.AudioNativeProjectSettingsResponseModel.Status` (enum)
- `ElevenLabs.AudioSchema` (struct)
- `ElevenLabs.AudioSchema.TypeValue` (enum)
- `ElevenLabs.AudioSegment` (struct)
- `ElevenLabs.AuthConnectionLocator` (struct)
- `ElevenLabs.AutoRebaseAttempt` (struct)
- `ElevenLabs.AutoRebaseAttempt.Outcome` (enum)
- `ElevenLabs.AutoSyncInfo` (struct)
- `ElevenLabs.BackgroundSoundConfig` (struct)
- `ElevenLabs.BackgroundSoundConfig.SourceId` (enum)
- `ElevenLabs.BackgroundSoundConfigWorkflowOverride` (struct)
- `ElevenLabs.BackgroundSoundConfigWorkflowOverride.SourceId` (enum)
- `ElevenLabs.BackupLLMDefault` (struct)
- `ElevenLabs.BackupLLMDefault.Preference` (enum)
- `ElevenLabs.BackupLLMDisabled` (struct)
- `ElevenLabs.BackupLLMDisabled.Preference` (enum)
- `ElevenLabs.BackupLLMOverride` (struct)
- `ElevenLabs.BackupLLMOverride.Order` (enum)
- `ElevenLabs.BackupLLMOverride.Preference` (enum)
- `ElevenLabs.Base64FileSource` (struct)
- `ElevenLabs.Base64FileSource.MediaType` (enum)
- `ElevenLabs.Base64FileSource.TypeValue` (enum)
- `ElevenLabs.BaseTurnConfig` (struct)
- `ElevenLabs.BaseTurnConfig.Mode` (enum)
- `ElevenLabs.BaseTurnConfig.SpellingPatience` (enum)
- `ElevenLabs.BaseTurnConfig.TurnEagerness` (enum)
- `ElevenLabs.BaseTurnConfig.TurnModel` (enum)
- `ElevenLabs.BatchCallWhatsAppParams` (struct)
- `ElevenLabs.BatchCallingCampaignInformation` (struct)
- `ElevenLabs.BatchCallingCampaignInformation.ConversationType` (enum)
- `ElevenLabs.BatchFailureResponseModel` (struct)
- `ElevenLabs.BatchFailureResponseModel.Status` (enum)
- `ElevenLabs.BehaviorOverride` (struct)
- `ElevenLabs.BehaviorOverride.InteractionBudget` (enum)
- `ElevenLabs.BehaviorOverride.OutputFormat` (enum)
- `ElevenLabs.BehaviorOverride.Verbosity` (enum)
- `ElevenLabs.BinaryScoring` (struct)
- `ElevenLabs.BinaryScoring.Mode` (enum)
- `ElevenLabs.BooleanSchema` (struct)
- `ElevenLabs.BooleanSchema.TypeValue` (enum)
- `ElevenLabs.BulkOperationCounts` (struct)
- `ElevenLabs.BulkOperationError` (struct)
- `ElevenLabs.CallingIntervalPolicy` (struct)
- `ElevenLabs.CancelCalendarEventParams` (struct)
- `ElevenLabs.CancelCalendarEventParams.SmbToolType` (enum)
- `ElevenLabs.CancelGroupSessionForAllParams` (struct)
- `ElevenLabs.CancelGroupSessionForAllParams.SmbToolType` (enum)
- `ElevenLabs.CancelGroupSessionRegistrationParams` (struct)
- `ElevenLabs.CancelGroupSessionRegistrationParams.SmbToolType` (enum)
- `ElevenLabs.CancelOrderParams` (struct)
- `ElevenLabs.CancelOrderParams.SmbToolType` (enum)
- `ElevenLabs.CanvasPlacement` (struct)
- `ElevenLabs.CaptionStyleCharacterAnimationModel` (struct)
- `ElevenLabs.CaptionStyleCharacterAnimationModel.EnterType` (enum)
- `ElevenLabs.CaptionStyleCharacterAnimationModel.ExitType` (enum)
- `ElevenLabs.CaptionStyleHorizontalPlacementModel` (struct)
- `ElevenLabs.CaptionStyleHorizontalPlacementModel.Align` (enum)
- `ElevenLabs.CaptionStyleSectionAnimationModel` (struct)
- `ElevenLabs.CaptionStyleSectionAnimationModel.EnterType` (enum)
- `ElevenLabs.CaptionStyleSectionAnimationModel.ExitType` (enum)
- `ElevenLabs.CaptionStyleTemplateModel` (struct)
- `ElevenLabs.CaptionStyleVerticalPlacementModel` (struct)
- `ElevenLabs.CaptionStyleVerticalPlacementModel.Align` (enum)
- `ElevenLabs.CaptionStyleWordAnimationModel` (struct)
- `ElevenLabs.CaptionStyleWordAnimationModel.EnterType` (enum)
- `ElevenLabs.CaptionStyleWordAnimationModel.ExitType` (enum)
- `ElevenLabs.ChannelPool` (struct)
- `ElevenLabs.ChannelPool.Channels` (enum)
- `ElevenLabs.ChapterContentBlockExtendableNodeResponseModel` (struct)
- `ElevenLabs.ChapterContentBlockExtendableNodeResponseModel.TypeValue` (enum)
- `ElevenLabs.ChapterContentBlockTtsNodeResponseModel` (struct)
- `ElevenLabs.ChapterContentBlockTtsNodeResponseModel.TypeValue` (enum)
- `ElevenLabs.ChapterContentParagraphTtsNodeInputModel` (struct)
- `ElevenLabs.ChapterContentParagraphTtsNodeInputModel.TypeValue` (enum)
- `ElevenLabs.ChapterSnapshotResponseModel` (struct)
- `ElevenLabs.CharacterAlignmentModel` (struct)
- `ElevenLabs.CharacterAlignmentResponseModel` (struct)
- `ElevenLabs.CheckServiceAvailabilityParams` (struct)
- `ElevenLabs.CheckServiceAvailabilityParams.SmbToolType` (enum)
- `ElevenLabs.Choices` (struct)
- `ElevenLabs.Choices.Buffer` (typealias)
- `ElevenLabs.Choices.Failure` (typealias)
- `ElevenLabs.Choices.Input` (typealias)
- `ElevenLabs.ChunkingOverride` (struct)
- `ElevenLabs.ChunkingOverrideRequestModel` (struct)
- `ElevenLabs.ClientToolCallClientEventData` (struct)
- `ElevenLabs.ClientToolCallRequiredAction` (struct)
- `ElevenLabs.ClientToolCallRequiredAction.TypeValue` (enum)
- `ElevenLabs.ClipAnimation` (struct)
- `ElevenLabs.ClipAnimation.EnterEffect` (enum)
- `ElevenLabs.ClipAnimation.ExitEffect` (enum)
- `ElevenLabs.ClosedOutcome` (struct)
- `ElevenLabs.ClosedOutcome.Reason` (enum)
- `ElevenLabs.ClosedOutcome.Status` (enum)
- `ElevenLabs.ColumnFilter` (struct)
- `ElevenLabs.ColumnFilter.Operation` (enum)
- `ElevenLabs.ColumnFilter.Values` (enum)
- `ElevenLabs.ComputedUsagePlatformLimit` (struct)
- `ElevenLabs.ConfirmChangeParams` (struct)
- `ElevenLabs.ConfirmChangeParams.SmbToolType` (enum)
- `ElevenLabs.ConflictResolution` (struct)
- `ElevenLabs.ConflictResolution.Choice` (enum)
- `ElevenLabs.ConstantSchemaOverride` (struct)
- `ElevenLabs.ConstantSchemaOverride.ConstantValue` (enum)
- `ElevenLabs.ConstantSchemaOverride.Source` (enum)
- `ElevenLabs.ContentThresholdGuardrail` (struct)
- `ElevenLabs.ContentThresholdGuardrail.Threshold` (enum)
- `ElevenLabs.ContentThresholdGuardrail.Threshold.Choice` (enum)
- `ElevenLabs.ContextUsageClientEventData` (struct)
- `ElevenLabs.ContextualUpdateInfo` (struct)
- `ElevenLabs.ContextualUpdateInputItem` (struct)
- `ElevenLabs.ContextualUpdateInputItem.Placement` (enum)
- `ElevenLabs.ContextualUpdateInputItem.TypeValue` (enum)
- `ElevenLabs.Contributor` (struct)
- `ElevenLabs.ConvAIDynamicVariable` (struct)
- `ElevenLabs.ConvAIEnvVarLocator` (struct)
- `ElevenLabs.ConvAIFileUploadResponseModel` (struct)
- `ElevenLabs.ConvAISecretLocator` (struct)
- `ElevenLabs.ConvAIUserSecretDBModel` (struct)
- `ElevenLabs.ConvAIWebhooks` (struct)
- `ElevenLabs.ConvAIWebhooks.Events` (enum)
- `ElevenLabs.ConvAIWebhooks.TranscriptFormat` (enum)
- `ElevenLabs.ConversationASRUsageModel` (struct)
- `ElevenLabs.ConversationConfigOverride` (struct)
- `ElevenLabs.ConversationConfigOverrideConfig` (struct)
- `ElevenLabs.ConversationDeletionSettings` (struct)
- `ElevenLabs.ConversationGroupSharingSummary` (struct)
- `ElevenLabs.ConversationGroupSharingSummary.EveryoneRole` (enum)
- `ElevenLabs.ConversationHistoryElevenAssistantCommonModel` (struct)
- `ElevenLabs.ConversationHistoryErrorCommonModel` (struct)
- `ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel` (struct)
- `ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel.Result` (enum)
- `ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel.ScoringMode` (enum)
- `ElevenLabs.ConversationHistoryExotelPhoneCallModel` (struct)
- `ElevenLabs.ConversationHistoryExotelPhoneCallModel.CallResult` (enum)
- `ElevenLabs.ConversationHistoryExotelPhoneCallModel.Direction` (enum)
- `ElevenLabs.ConversationHistoryExotelPhoneCallModel.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryFeedbackCommonModel` (struct)
- `ElevenLabs.ConversationHistoryFeedbackCommonModel.OverallScore` (enum)
- `ElevenLabs.ConversationHistoryFeedbackCommonModel.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryMultivoiceMessagePartModel` (struct)
- `ElevenLabs.ConversationHistoryRagUsageCommonModel` (struct)
- `ElevenLabs.ConversationHistoryRedactionConfig` (struct)
- `ElevenLabs.ConversationHistoryRedactionConfig.Entities` (enum)
- `ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel` (struct)
- `ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.CallResult` (enum)
- `ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.Direction` (enum)
- `ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptFileInputResponseModel` (struct)
- `ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails` (struct)
- `ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptToolCallIntegrationFunctionDetails` (struct)
- `ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails` (struct)
- `ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails` (struct)
- `ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTwilioPhoneCallModel` (struct)
- `ElevenLabs.ConversationHistoryTwilioPhoneCallModel.CallResult` (enum)
- `ElevenLabs.ConversationHistoryTwilioPhoneCallModel.Direction` (enum)
- `ElevenLabs.ConversationHistoryTwilioPhoneCallModel.TypeValue` (enum)
- `ElevenLabs.ConversationInitiationSourceInfo` (struct)
- `ElevenLabs.ConversationInitiationSourceInfo.Source` (enum)
- `ElevenLabs.ConversationProgress` (struct)
- `ElevenLabs.ConversationReasoningModel` (struct)
- `ElevenLabs.ConversationSentimentAnalysis` (struct)
- `ElevenLabs.ConversationSentimentAnalysis.OverallLabel` (enum)
- `ElevenLabs.ConversationSignedUrlResponseModel` (struct)
- `ElevenLabs.ConversationSummaryMessageModel` (struct)
- `ElevenLabs.ConversationSummaryMessageModel.Role` (enum)
- `ElevenLabs.ConversationTagResponseModel` (struct)
- `ElevenLabs.ConversationTokenResponseModel` (struct)
- `ElevenLabs.ConversationTokenResponseModel.Purpose` (enum)
- `ElevenLabs.ConversationVoiceRewardModel` (struct)
- `ElevenLabs.ConversationVoiceUsageModel` (struct)
- `ElevenLabs.ConvertChapterResponseModel` (struct)
- `ElevenLabs.ConvertProjectResponseModel` (struct)
- `ElevenLabs.CreateAgentBranchResponseModel` (struct)
- `ElevenLabs.CreateAgentConversationResponse` (struct)
- `ElevenLabs.CreateAgentMergeProposalResponseModel` (struct)
- `ElevenLabs.CreateAgentProcedureParams` (struct)
- `ElevenLabs.CreateAgentProcedureParams.SmbToolType` (enum)
- `ElevenLabs.CreateAgentResponseModel` (struct)
- `ElevenLabs.CreateAgentRuleParams` (struct)
- `ElevenLabs.CreateAgentRuleParams.SmbToolType` (enum)
- `ElevenLabs.CreateAgentTestFolderResponseModel` (struct)
- `ElevenLabs.CreateAgentTestResponseModel` (struct)
- `ElevenLabs.CreateAssetParams` (struct)
- `ElevenLabs.CreateAssetParams.SmbToolType` (enum)
- `ElevenLabs.CreateBasicAuthRequest` (struct)
- `ElevenLabs.CreateBasicAuthRequest.AuthType` (enum)
- `ElevenLabs.CreateBearerAuthRequest` (struct)
- `ElevenLabs.CreateBearerAuthRequest.AuthType` (enum)
- `ElevenLabs.CreateClientAppointmentParams` (struct)
- `ElevenLabs.CreateClientAppointmentParams.SmbToolType` (enum)
- `ElevenLabs.CreateClientInteractionParams` (struct)
- `ElevenLabs.CreateClientInteractionParams.SmbToolType` (enum)
- `ElevenLabs.CreateClientParams` (struct)
- `ElevenLabs.CreateClientParams.SmbToolType` (enum)
- `ElevenLabs.CreateCustomHeaderAuthRequest` (struct)
- `ElevenLabs.CreateCustomHeaderAuthRequest.AuthType` (enum)
- `ElevenLabs.CreateExotelPhoneNumberRequest` (struct)
- `ElevenLabs.CreateExotelPhoneNumberRequest.ApiSubdomain` (enum)
- `ElevenLabs.CreateExotelPhoneNumberRequest.Provider` (enum)
- `ElevenLabs.CreateHolidayParams` (struct)
- `ElevenLabs.CreateHolidayParams.SmbToolType` (enum)
- `ElevenLabs.CreateLocationParams` (struct)
- `ElevenLabs.CreateLocationParams.SmbToolType` (enum)
- `ElevenLabs.CreateMTLSAuthRequest` (struct)
- `ElevenLabs.CreateMTLSAuthRequest.AuthType` (enum)
- `ElevenLabs.CreateOAuth2ClientCredsRequest` (struct)
- `ElevenLabs.CreateOAuth2ClientCredsRequest.AuthType` (enum)
- `ElevenLabs.CreateOAuth2JWTRequest` (struct)
- `ElevenLabs.CreateOAuth2JWTRequest.Algorithm` (enum)
- `ElevenLabs.CreateOAuth2JWTRequest.AuthType` (enum)
- `ElevenLabs.CreateOAuth2JWTRequest.JwtUsage` (enum)
- `ElevenLabs.CreateOAuth2JWTRequest.TokenResponseField` (enum)
- `ElevenLabs.CreateOrderParams` (struct)
- `ElevenLabs.CreateOrderParams.SmbToolType` (enum)
- `ElevenLabs.CreateOrderRequest` (struct)
- `ElevenLabs.CreateOrderResponse` (struct)
- `ElevenLabs.CreatePhoneNumberResponseModel` (struct)
- `ElevenLabs.CreatePrivateKeyJWTRequest` (struct)
- `ElevenLabs.CreatePrivateKeyJWTRequest.Algorithm` (enum)
- `ElevenLabs.CreatePrivateKeyJWTRequest.AuthType` (enum)
- `ElevenLabs.CreateProcedureResponseModel` (struct)
- `ElevenLabs.CreateProductParams` (struct)
- `ElevenLabs.CreateProductParams.SmbToolType` (enum)
- `ElevenLabs.CreateProductQuoteRequestParams` (struct)
- `ElevenLabs.CreateProductQuoteRequestParams.SmbToolType` (enum)
- `ElevenLabs.CreatePronunciationDictionaryResponseModel` (struct)
- `ElevenLabs.CreateServiceParams` (struct)
- `ElevenLabs.CreateServiceParams.SmbToolType` (enum)
- `ElevenLabs.CreateServiceQuoteRequestParams` (struct)
- `ElevenLabs.CreateServiceQuoteRequestParams.SmbToolType` (enum)
- `ElevenLabs.CreateStaffParams` (struct)
- `ElevenLabs.CreateStaffParams.SmbToolType` (enum)
- `ElevenLabs.CreateStringEnvironmentVariableRequest` (struct)
- `ElevenLabs.CreateStringEnvironmentVariableRequest.TypeValue` (enum)
- `ElevenLabs.CreateTransferRuleParams` (struct)
- `ElevenLabs.CreateTransferRuleParams.SmbToolType` (enum)
- `ElevenLabs.CueOptionsRequest` (struct)
- `ElevenLabs.CustomSIPHeader` (struct)
- `ElevenLabs.CustomSIPHeader.TypeValue` (enum)
- `ElevenLabs.CustomSIPHeaderWithDynamicVariable` (struct)
- `ElevenLabs.CustomSIPHeaderWithDynamicVariable.TypeValue` (enum)
- `ElevenLabs.DTMFInputConfig` (struct)
- `ElevenLabs.DashboardCallSuccessChartModel` (struct)
- `ElevenLabs.DashboardCallSuccessChartModel.TypeValue` (enum)
- `ElevenLabs.DashboardCriteriaChartModel` (struct)
- `ElevenLabs.DashboardCriteriaChartModel.TypeValue` (enum)
- `ElevenLabs.DashboardDataCollectionChartModel` (struct)
- `ElevenLabs.DashboardDataCollectionChartModel.TypeValue` (enum)
- `ElevenLabs.DataCollectionConfig` (struct)
- `ElevenLabs.DataCollectionPolicy` (struct)
- `ElevenLabs.DateModel` (struct)
- `ElevenLabs.DefaultSharingGroupConfig` (struct)
- `ElevenLabs.DefaultSharingGroupConfig.PermissionLevel` (enum)
- `ElevenLabs.DeleteAgentHoldAudioResponseModel` (struct)
- `ElevenLabs.DeleteAgentProcedureParams` (struct)
- `ElevenLabs.DeleteAgentProcedureParams.SmbToolType` (enum)
- `ElevenLabs.DeleteAgentRuleParams` (struct)
- `ElevenLabs.DeleteAgentRuleParams.SmbToolType` (enum)
- `ElevenLabs.DeleteAssetParams` (struct)
- `ElevenLabs.DeleteAssetParams.SmbToolType` (enum)
- `ElevenLabs.DeleteCalendarEventParams` (struct)
- `ElevenLabs.DeleteCalendarEventParams.SmbToolType` (enum)
- `ElevenLabs.DeleteChapterResponseModel` (struct)
- `ElevenLabs.DeleteClientInteractionParams` (struct)
- `ElevenLabs.DeleteClientInteractionParams.SmbToolType` (enum)
- `ElevenLabs.DeleteClientParams` (struct)
- `ElevenLabs.DeleteClientParams.SmbToolType` (enum)
- `ElevenLabs.DeleteDubbingResponseModel` (struct)
- `ElevenLabs.DeleteGroupSessionParams` (struct)
- `ElevenLabs.DeleteGroupSessionParams.SmbToolType` (enum)
- `ElevenLabs.DeleteHistoryItemResponse` (struct)
- `ElevenLabs.DeleteHolidayParams` (struct)
- `ElevenLabs.DeleteHolidayParams.SmbToolType` (enum)
- `ElevenLabs.DeleteLocationParams` (struct)
- `ElevenLabs.DeleteLocationParams.SmbToolType` (enum)
- `ElevenLabs.DeleteProductParams` (struct)
- `ElevenLabs.DeleteProductParams.SmbToolType` (enum)
- `ElevenLabs.DeleteProjectResponseModel` (struct)
- `ElevenLabs.DeleteSampleResponseModel` (struct)
- `ElevenLabs.DeleteServiceParams` (struct)
- `ElevenLabs.DeleteServiceParams.SmbToolType` (enum)
- `ElevenLabs.DeleteStaffParams` (struct)
- `ElevenLabs.DeleteStaffParams.SmbToolType` (enum)
- `ElevenLabs.DeleteTransferRuleParams` (struct)
- `ElevenLabs.DeleteTransferRuleParams.SmbToolType` (enum)
- `ElevenLabs.DeleteUserVoiceCollectionResponseModel` (struct)
- `ElevenLabs.DeleteVoiceResponseModel` (struct)
- `ElevenLabs.DeleteVoiceSampleResponseModel` (struct)
- `ElevenLabs.DeleteWorkspaceGroupMemberResponseModel` (struct)
- `ElevenLabs.DeleteWorkspaceInviteResponseModel` (struct)
- `ElevenLabs.DeleteWorkspaceWebhookResponseModel` (struct)
- `ElevenLabs.DeliverableInfo` (struct)
- `ElevenLabs.DependentAvailableAgentIdentifier` (struct)
- `ElevenLabs.DependentAvailableAgentIdentifier.AccessLevel` (enum)
- `ElevenLabs.DependentAvailableAgentIdentifier.TypeValue` (enum)
- `ElevenLabs.DependentAvailableMCPServerIdentifier` (struct)
- `ElevenLabs.DependentAvailableMCPServerIdentifier.AccessLevel` (enum)
- `ElevenLabs.DependentAvailableMCPServerIdentifier.TypeValue` (enum)
- `ElevenLabs.DependentAvailableToolIdentifier` (struct)
- `ElevenLabs.DependentAvailableToolIdentifier.AccessLevel` (enum)
- `ElevenLabs.DependentAvailableToolIdentifier.TypeValue` (enum)
- `ElevenLabs.DependentBranchInfo` (struct)
- `ElevenLabs.DependentEnvironmentVariableIdentifier` (struct)
- `ElevenLabs.DependentIntegrationConnectionIdentifier` (struct)
- `ElevenLabs.DependentPhoneNumberIdentifier` (struct)
- `ElevenLabs.DependentPhoneNumberIdentifier.Provider` (enum)
- `ElevenLabs.DependentUnknownAgentIdentifier` (struct)
- `ElevenLabs.DependentUnknownAgentIdentifier.TypeValue` (enum)
- `ElevenLabs.DependentUnknownMCPServerIdentifier` (struct)
- `ElevenLabs.DependentUnknownMCPServerIdentifier.TypeValue` (enum)
- `ElevenLabs.DependentUnknownToolIdentifier` (struct)
- `ElevenLabs.DependentUnknownToolIdentifier.TypeValue` (enum)
- `ElevenLabs.DetectedEntity` (struct)
- `ElevenLabs.DeviceModel` (struct)
- `ElevenLabs.DialogueInput` (struct)
- `ElevenLabs.DialogueInputResponseModel` (struct)
- `ElevenLabs.DiscountResponseModel` (struct)
- `ElevenLabs.DoDubbingResponseModel` (struct)
- `ElevenLabs.DocxExportOptions` (struct)
- `ElevenLabs.DocxExportOptions.Format` (enum)
- `ElevenLabs.DubOrderItemRequest` (struct)
- `ElevenLabs.DubOrderItemRequest.Kind` (enum)
- `ElevenLabs.DubbingError` (struct)
- `ElevenLabs.DubbingLanguageOutputs` (struct)
- `ElevenLabs.DubbingMediaMetadata` (struct)
- `ElevenLabs.DubbingMediaReference` (struct)
- `ElevenLabs.DubbingRegenerateResponse` (struct)
- `ElevenLabs.DubbingRenderResponseModel` (struct)
- `ElevenLabs.DubbingSegmentUpdateRequest` (struct)
- `ElevenLabs.DubbingSourceMediaInfo` (struct)
- `ElevenLabs.DubbingTargetSegmentUpdateRequest` (struct)
- `ElevenLabs.DubbingTargetTranscriptSegment` (struct)
- `ElevenLabs.DubbingTranscriptCharacter` (struct)
- `ElevenLabs.DubbingTranscriptRevisionResponse` (struct)
- `ElevenLabs.DubbingTranscriptSegment` (struct)
- `ElevenLabs.DummyToolResultModel` (struct)
- `ElevenLabs.DummyToolResultModel.ResultType` (enum)
- `ElevenLabs.DuplicateSpeechEngineRequest` (struct)
- `ElevenLabs.DynamicVariableAssignment` (struct)
- `ElevenLabs.DynamicVariableAssignment.Source` (enum)
- `ElevenLabs.DynamicVariableSchemaOverride` (struct)
- `ElevenLabs.DynamicVariableSchemaOverride.Source` (enum)
- `ElevenLabs.DynamicVariableUpdateCommonModel` (struct)
- `ElevenLabs.DynamicVariablesConfig` (struct)
- `ElevenLabs.DynamicVariablesConfigInput` (struct)
- `ElevenLabs.DynamicVariablesConfigOutput` (struct)
- `ElevenLabs.DynamicVariablesConfigWorkflowOverride` (struct)
- `ElevenLabs.EditVoiceResponseModel` (struct)
- `ElevenLabs.EditVoiceSettingsResponseModel` (struct)
- `ElevenLabs.EditedTranscript` (struct)
- `ElevenLabs.EditedTranscript.Kind` (enum)
- `ElevenLabs.EffectsSpecInput` (struct)
- `ElevenLabs.EffectsSpecOutput` (struct)
- `ElevenLabs.ElevenFlashV25VoiceSettings` (struct)
- `ElevenLabs.ElevenV3VoiceSettings` (struct)
- `ElevenLabs.Encoded` (struct)
- `ElevenLabs.Encoded.Fields` (struct)
- `ElevenLabs.Encoded.Fields.Buffer` (typealias)
- `ElevenLabs.Encoded.Fields.Failure` (typealias)
- `ElevenLabs.Encoded.Fields.Input` (typealias)
- `ElevenLabs.Encoded.Fields.Output` (typealias)
- `ElevenLabs.EndCallToolConfig` (struct)
- `ElevenLabs.EndCallToolConfig.SystemToolType` (enum)
- `ElevenLabs.EndCallToolResultModel` (struct)
- `ElevenLabs.EndCallToolResultModel.ResultType` (enum)
- `ElevenLabs.EndCallToolResultModel.Status` (enum)
- `ElevenLabs.EndCallTriggerAction` (struct)
- `ElevenLabs.EndCallTriggerAction.TypeValue` (enum)
- `ElevenLabs.EndProcedureToolResultErrorModel` (struct)
- `ElevenLabs.EndProcedureToolResultErrorModel.ResultType` (enum)
- `ElevenLabs.EndProcedureToolResultErrorModel.Status` (enum)
- `ElevenLabs.EndProcedureToolResultSuccessModel` (struct)
- `ElevenLabs.EndProcedureToolResultSuccessModel.CompletionBehavior` (enum)
- `ElevenLabs.EndProcedureToolResultSuccessModel.ResultType` (enum)
- `ElevenLabs.EndProcedureToolResultSuccessModel.Status` (enum)
- `ElevenLabs.EnvironmentAuthConnectionLocator` (struct)
- `ElevenLabs.EnvironmentResponse` (struct)
- `ElevenLabs.EnvironmentVariableAuthConnectionValue` (struct)
- `ElevenLabs.EnvironmentVariableAuthConnectionValueRequest` (struct)
- `ElevenLabs.EnvironmentVariableSecretValue` (struct)
- `ElevenLabs.EnvironmentVariableSecretValueRequest` (struct)
- `ElevenLabs.EraseUserMemoryResponseModel` (struct)
- `ElevenLabs.EvaluationCriteriaSummaryResult` (struct)
- `ElevenLabs.EvaluationCriteriaSummaryResult.Result` (enum)
- `ElevenLabs.ExactParameterEvaluationStrategy` (struct)
- `ElevenLabs.ExactParameterEvaluationStrategy.TypeValue` (enum)
- `ElevenLabs.ExotelOutboundCallResponse` (struct)
- `ElevenLabs.ExpiresAfter` (struct)
- `ElevenLabs.ExpiresAfter.Anchor` (enum)
- `ElevenLabs.ExternalFileSyncInfo` (struct)
- `ElevenLabs.ExternalFileSyncInfo.TypeValue` (enum)
- `ElevenLabs.ExternalFolderSyncInfo` (struct)
- `ElevenLabs.ExternalFolderSyncInfo.TypeValue` (enum)
- `ElevenLabs.FeatureStatusCommonModel` (struct)
- `ElevenLabs.FieldConflict` (struct)
- `ElevenLabs.FieldConflict.Section` (enum)
- `ElevenLabs.FileIdSource` (struct)
- `ElevenLabs.FileIdSource.TypeValue` (enum)
- `ElevenLabs.FileInputConfig` (struct)
- `ElevenLabs.FileInputConfigWorkflowOverride` (struct)
- `ElevenLabs.FileRefreshStatus` (struct)
- `ElevenLabs.FileRefreshStatus.Status` (enum)
- `ElevenLabs.FindAgentsUserByIdentityResponseModel` (struct)
- `ElevenLabs.FlattenedConfigOverrides` (struct)
- `ElevenLabs.FocusGuardrail` (struct)
- `ElevenLabs.FollowUpRequestCounts` (struct)
- `ElevenLabs.FollowupContextPolicy` (struct)
- `ElevenLabs.ForcedAlignmentCharacterResponseModel` (struct)
- `ElevenLabs.ForcedAlignmentWordResponseModel` (struct)
- `ElevenLabs.FrustratedConversationRef` (struct)
- `ElevenLabs.FrustratedConversationRef.OverallLabel` (enum)
- `ElevenLabs.GenerationReference` (struct)
- `ElevenLabs.GenerationReference.TypeValue` (enum)
- `ElevenLabs.GetAgentConfigParams` (struct)
- `ElevenLabs.GetAgentConfigParams.SmbToolType` (enum)
- `ElevenLabs.GetAgentKnowledgebaseSizeResponseModel` (struct)
- `ElevenLabs.GetAnalyticsSummaryParams` (struct)
- `ElevenLabs.GetAnalyticsSummaryParams.SmbToolType` (enum)
- `ElevenLabs.GetAppointmentByConfirmationNumberParams` (struct)
- `ElevenLabs.GetAppointmentByConfirmationNumberParams.SmbToolType` (enum)
- `ElevenLabs.GetBookingPageSettingsParams` (struct)
- `ElevenLabs.GetBookingPageSettingsParams.SmbToolType` (enum)
- `ElevenLabs.GetBookingSlugStatusParams` (struct)
- `ElevenLabs.GetBookingSlugStatusParams.SmbToolType` (enum)
- `ElevenLabs.GetClientAppointmentsParams` (struct)
- `ElevenLabs.GetClientAppointmentsParams.SmbToolType` (enum)
- `ElevenLabs.GetClientByPhoneParams` (struct)
- `ElevenLabs.GetClientByPhoneParams.SmbToolType` (enum)
- `ElevenLabs.GetClientOrdersParams` (struct)
- `ElevenLabs.GetClientOrdersParams.SmbToolType` (enum)
- `ElevenLabs.GetConversationDetailsParams` (struct)
- `ElevenLabs.GetConversationDetailsParams.SmbToolType` (enum)
- `ElevenLabs.GetCrawlJobResponseModel` (struct)
- `ElevenLabs.GetCrawlJobResponseModel.Status` (enum)
- `ElevenLabs.GetCrawlJobResponseModel.TypeValue` (enum)
- `ElevenLabs.GetLiveCountResponse` (struct)
- `ElevenLabs.GetMemberUsageLimitResponseModel` (struct)
- `ElevenLabs.GetOrCreateRAGIndexRequestModel` (struct)
- `ElevenLabs.GetOrCreateRAGIndexRequestModel.Model` (enum)
- `ElevenLabs.GetOrderByConfirmationNumberParams` (struct)
- `ElevenLabs.GetOrderByConfirmationNumberParams.SmbToolType` (enum)
- `ElevenLabs.GetPhoneNumberInboundSIPTrunkConfigResponseModel` (struct)
- `ElevenLabs.GetPhoneNumberInboundSIPTrunkConfigResponseModel.MediaEncryption` (enum)
- `ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel` (struct)
- `ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.EnabledCodecs` (enum)
- `ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.MediaEncryption` (enum)
- `ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.Transport` (enum)
- `ElevenLabs.GetPronunciationDictionaryMetadataResponseModel` (struct)
- `ElevenLabs.GetPronunciationDictionaryMetadataResponseModel.PermissionOnResource` (enum)
- `ElevenLabs.GetScheduleParams` (struct)
- `ElevenLabs.GetScheduleParams.SmbToolType` (enum)
- `ElevenLabs.GetWhatsAppAccountResponse` (struct)
- `ElevenLabs.GetWhatsAppAccountResponse.AccountType` (enum)
- `ElevenLabs.GetWorkspacePlanParams` (struct)
- `ElevenLabs.GetWorkspacePlanParams.SmbToolType` (enum)
- `ElevenLabs.GuardrailClassifierVerdict` (struct)
- `ElevenLabs.GuardrailClassifierVerdict.TypeValue` (enum)
- `ElevenLabs.GuardrailLLMVerdict` (struct)
- `ElevenLabs.GuardrailLLMVerdict.TypeValue` (enum)
- `ElevenLabs.GuardrailUnknownVerdict` (struct)
- `ElevenLabs.GuardrailUnknownVerdict.TypeValue` (enum)
- `ElevenLabs.HistoryAlignmentResponseModel` (struct)
- `ElevenLabs.HtmlExportOptions` (struct)
- `ElevenLabs.HtmlExportOptions.Format` (enum)
- `ElevenLabs.HumanVoiceGuardrail` (struct)
- `ElevenLabs.Icon` (struct)
- `ElevenLabs.Icon.Theme` (enum)
- `ElevenLabs.IdentityPolicyRule` (struct)
- `ElevenLabs.IdentityPolicyRule.VerificationMethod` (enum)
- `ElevenLabs.ImageAvatar` (struct)
- `ElevenLabs.ImageAvatar.TypeValue` (enum)
- `ElevenLabs.ImageSchema` (struct)
- `ElevenLabs.ImageSchema.TypeValue` (enum)
- `ElevenLabs.ImageSubject` (struct)
- `ElevenLabs.Indirect` (struct)
- `ElevenLabs.Indirect.Codec` (struct)
- `ElevenLabs.Indirect.Codec.Buffer` (typealias)
- `ElevenLabs.Indirect.Codec.Failure` (typealias)
- `ElevenLabs.Indirect.Codec.Input` (typealias)
- `ElevenLabs.Indirect.Codec.Output` (typealias)
- `ElevenLabs.InlineAudioReference` (struct)
- `ElevenLabs.InlineAudioReference.MimeType` (enum)
- `ElevenLabs.InlineAudioReference.TypeValue` (enum)
- `ElevenLabs.InlineBase64Reference` (struct)
- `ElevenLabs.InlineBase64Reference.MimeType` (enum)
- `ElevenLabs.InlineBase64Reference.TypeValue` (enum)
- `ElevenLabs.InlineImageReference` (struct)
- `ElevenLabs.InlineImageReference.MimeType` (enum)
- `ElevenLabs.InlineImageReference.TypeValue` (enum)
- `ElevenLabs.InlineVideoReference` (struct)
- `ElevenLabs.InlineVideoReference.MimeType` (enum)
- `ElevenLabs.InlineVideoReference.TypeValue` (enum)
- `ElevenLabs.IntegerSchema` (struct)
- `ElevenLabs.IntegerSchema.TypeValue` (enum)
- `ElevenLabs.IssueCommentResponseModel` (struct)
- `ElevenLabs.IssuePriorityChangeResponseModel` (struct)
- `ElevenLabs.IssuePriorityChangeResponseModel.Priority` (enum)
- `ElevenLabs.IssueSearchMatchResponseModel` (struct)
- `ElevenLabs.IssueSearchMatchResponseModel.Field` (enum)
- `ElevenLabs.IssueStatusChangeResponseModel` (struct)
- `ElevenLabs.IssueStatusChangeResponseModel.Status` (enum)
- `ElevenLabs.KbExternalSyncJob` (struct)
- `ElevenLabs.KbExternalSyncJob.Status` (enum)
- `ElevenLabs.KbExternalSyncJob.SyncType` (enum)
- `ElevenLabs.KbExternalSyncJob.TriggeredBy` (enum)
- `ElevenLabs.KbExternalSyncJob.TypeValue` (enum)
- `ElevenLabs.KnowledgeBaseChunkEntry` (struct)
- `ElevenLabs.KnowledgeBaseChunkEntry.TypeValue` (enum)
- `ElevenLabs.KnowledgeBaseDeletedResponseModel` (struct)
- `ElevenLabs.KnowledgeBaseDocumentChunkResponseModel` (struct)
- `ElevenLabs.KnowledgeBaseDocumentEntry` (struct)
- `ElevenLabs.KnowledgeBaseDocumentEntry.TypeValue` (enum)
- `ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel` (struct)
- `ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel` (struct)
- `ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel` (struct)
- `ElevenLabs.KnowledgeBaseLocator` (struct)
- `ElevenLabs.KnowledgeBaseLocator.TypeValue` (enum)
- `ElevenLabs.KnowledgeBaseLocator.UsageMode` (enum)
- `ElevenLabs.KnowledgeBaseRagChunkModel` (struct)
- `ElevenLabs.KnowledgeBaseRagToolConfig` (struct)
- `ElevenLabs.KnowledgeBaseRagToolConfig.SystemToolType` (enum)
- `ElevenLabs.KnowledgeBaseSourceFileUrlResponseModel` (struct)
- `ElevenLabs.KnowledgeBaseToolConfig` (struct)
- `ElevenLabs.KnowledgeBaseToolConfig.EnabledStrategies` (enum)
- `ElevenLabs.KnowledgeBaseToolConfig.SystemToolType` (enum)
- `ElevenLabs.KnowledgeBaseToolInfo` (struct)
- `ElevenLabs.KnowledgeBaseToolInfo.EnabledStrategies` (enum)
- `ElevenLabs.LLMDeprecationConfigModel` (struct)
- `ElevenLabs.LLMLiteralJsonSchemaProperty` (struct)
- `ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue` (enum)
- `ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue.Choice` (enum)
- `ElevenLabs.LLMParameterEvaluationStrategy` (struct)
- `ElevenLabs.LLMParameterEvaluationStrategy.TypeValue` (enum)
- `ElevenLabs.LLMSchemaOverride` (struct)
- `ElevenLabs.LLMSchemaOverride.Source` (enum)
- `ElevenLabs.LLMTokensCategoryUsage` (struct)
- `ElevenLabs.LLMUsageCalculatorLLMResponseModel` (struct)
- `ElevenLabs.LLMUsageCalculatorLLMResponseModel.Llm` (enum)
- `ElevenLabs.LanguageAddedResponse` (struct)
- `ElevenLabs.LanguageDetectionToolConfig` (struct)
- `ElevenLabs.LanguageDetectionToolConfig.SystemToolType` (enum)
- `ElevenLabs.LanguageDetectionToolResultModel` (struct)
- `ElevenLabs.LanguageDetectionToolResultModel.ResultType` (enum)
- `ElevenLabs.LanguageDetectionToolResultModel.Status` (enum)
- `ElevenLabs.LanguageInfo` (struct)
- `ElevenLabs.LanguagePresetTranslation` (struct)
- `ElevenLabs.LanguageResponseModel` (struct)
- `ElevenLabs.LargeResultHandling` (struct)
- `ElevenLabs.LeadDeliveryView` (struct)
- `ElevenLabs.LeadDeliveryView.Stage` (enum)
- `ElevenLabs.LeadDeliveryView.Status` (enum)
- `ElevenLabs.LeadsProgress` (struct)
- `ElevenLabs.LeaveMessageParams` (struct)
- `ElevenLabs.LeaveMessageParams.SmbToolType` (enum)
- `ElevenLabs.LibraryVoiceMatchResponseModel` (struct)
- `ElevenLabs.LipsyncOutputs` (struct)
- `ElevenLabs.ListAgentProceduresParams` (struct)
- `ElevenLabs.ListAgentProceduresParams.SmbToolType` (enum)
- `ElevenLabs.ListAgentReferencesParams` (struct)
- `ElevenLabs.ListAgentReferencesParams.SmbToolType` (enum)
- `ElevenLabs.ListAgentRulesParams` (struct)
- `ElevenLabs.ListAgentRulesParams.SmbToolType` (enum)
- `ElevenLabs.ListAssetsParams` (struct)
- `ElevenLabs.ListAssetsParams.SmbToolType` (enum)
- `ElevenLabs.ListCalendarEventsParams` (struct)
- `ElevenLabs.ListCalendarEventsParams.SmbToolType` (enum)
- `ElevenLabs.ListClientInteractionsParams` (struct)
- `ElevenLabs.ListClientInteractionsParams.SmbToolType` (enum)
- `ElevenLabs.ListClientsParams` (struct)
- `ElevenLabs.ListClientsParams.SmbToolType` (enum)
- `ElevenLabs.ListCustomerFacingAgentsParams` (struct)
- `ElevenLabs.ListCustomerFacingAgentsParams.SmbToolType` (enum)
- `ElevenLabs.ListHolidaysParams` (struct)
- `ElevenLabs.ListHolidaysParams.SmbToolType` (enum)
- `ElevenLabs.ListKnowledgeGapsParams` (struct)
- `ElevenLabs.ListKnowledgeGapsParams.SmbToolType` (enum)
- `ElevenLabs.ListLocationsParams` (struct)
- `ElevenLabs.ListLocationsParams.SmbToolType` (enum)
- `ElevenLabs.ListNewActivityParams` (struct)
- `ElevenLabs.ListNewActivityParams.SmbToolType` (enum)
- `ElevenLabs.ListProductsParams` (struct)
- `ElevenLabs.ListProductsParams.SmbToolType` (enum)
- `ElevenLabs.ListResponseMeta` (struct)
- `ElevenLabs.ListServicesParams` (struct)
- `ElevenLabs.ListServicesParams.SmbToolType` (enum)
- `ElevenLabs.ListStaffParams` (struct)
- `ElevenLabs.ListStaffParams.SmbToolType` (enum)
- `ElevenLabs.ListTransferRulesParams` (struct)
- `ElevenLabs.ListTransferRulesParams.SmbToolType` (enum)
- `ElevenLabs.MCPApprovedToolDefinition` (struct)
- `ElevenLabs.MCPServerMetadataResponseModel` (struct)
- `ElevenLabs.MCPToolApprovalHash` (struct)
- `ElevenLabs.MCPToolApprovalHash.ApprovalPolicy` (enum)
- `ElevenLabs.MCPToolCallClientEventAwaitingApprovalData` (struct)
- `ElevenLabs.MCPToolCallClientEventAwaitingApprovalData.State` (enum)
- `ElevenLabs.MCPToolCallClientEventFailureData` (struct)
- `ElevenLabs.MCPToolCallClientEventFailureData.State` (enum)
- `ElevenLabs.MCPToolCallClientEventLoadingData` (struct)
- `ElevenLabs.MCPToolCallClientEventLoadingData.State` (enum)
- `ElevenLabs.MCPToolCallClientEventSuccessData` (struct)
- `ElevenLabs.MCPToolCallClientEventSuccessData.State` (enum)
- `ElevenLabs.ManualVerificationFileResponseModel` (struct)
- `ElevenLabs.MarkActivityReadParams` (struct)
- `ElevenLabs.MarkActivityReadParams.SmbToolType` (enum)
- `ElevenLabs.MatchAnythingParameterEvaluationStrategy` (struct)
- `ElevenLabs.MatchAnythingParameterEvaluationStrategy.TypeValue` (enum)
- `ElevenLabs.MediaGenerationCompletedResponse` (struct)
- `ElevenLabs.MediaGenerationCompletedResponse.Status` (enum)
- `ElevenLabs.MediaGenerationCreateResponse` (struct)
- `ElevenLabs.MediaGenerationCreateResponse.Status` (enum)
- `ElevenLabs.MediaGenerationFailedResponse` (struct)
- `ElevenLabs.MediaGenerationFailedResponse.FailureReason` (enum)
- `ElevenLabs.MediaGenerationFailedResponse.Status` (enum)
- `ElevenLabs.MediaGenerationInProgressResponse` (struct)
- `ElevenLabs.MediaGenerationInProgressResponse.Status` (enum)
- `ElevenLabs.MergeProposalComment` (struct)
- `ElevenLabs.MergeProposalReview` (struct)
- `ElevenLabs.MergeProposalReview.ReviewerRole` (enum)
- `ElevenLabs.MergeProposalReview.State` (enum)
- `ElevenLabs.MergedOutcome` (struct)
- `ElevenLabs.MergedOutcome.Status` (enum)
- `ElevenLabs.MetricRecord` (struct)
- `ElevenLabs.MetronomeUsageColumnFilter` (struct)
- `ElevenLabs.MetronomeUsageColumnFilter.Column` (enum)
- `ElevenLabs.MetronomeUsageColumnFilter.Operation` (enum)
- `ElevenLabs.MetronomeUsageColumnFilter.Values` (enum)
- `ElevenLabs.ModelRatesResponseModel` (struct)
- `ElevenLabs.MusicExploreSongSourceContext` (struct)
- `ElevenLabs.MusicExploreSongSourceContext.SourceType` (enum)
- `ElevenLabs.MusicFinetuneResponseModel` (struct)
- `ElevenLabs.MusicFinetuneResponseModel.CreatedBy` (enum)
- `ElevenLabs.MusicFinetuneResponseModel.FailureReason` (enum)
- `ElevenLabs.MusicFinetuneResponseModel.Status` (enum)
- `ElevenLabs.MusicFinetuneResponseModel.Visibility` (enum)
- `ElevenLabs.NumberSchema` (struct)
- `ElevenLabs.NumberSchema.TypeValue` (enum)
- `ElevenLabs.NumericDistributionAggregate` (struct)
- `ElevenLabs.NumericUniformScoring` (struct)
- `ElevenLabs.NumericUniformScoring.Mode` (enum)
- `ElevenLabs.OmitSchemaOverride` (struct)
- `ElevenLabs.OmitSchemaOverride.Source` (enum)
- `ElevenLabs.OpenAIAudioInputFormat` (struct)
- `ElevenLabs.OpenAIAudioInputFormat.TypeValue` (enum)
- `ElevenLabs.OpenAIAudioInputTranscription` (struct)
- `ElevenLabs.OpenAIAudioOutputFormat` (struct)
- `ElevenLabs.OpenAIAudioOutputFormat.TypeValue` (enum)
- `ElevenLabs.OpenAIFunctionTool` (struct)
- `ElevenLabs.OpenAIFunctionTool.TypeValue` (enum)
- `ElevenLabs.OpenAIMCPTool` (struct)
- `ElevenLabs.OpenAIMCPTool.RequireApproval` (enum)
- `ElevenLabs.OpenAIMCPTool.TypeValue` (enum)
- `ElevenLabs.OpenAIToolChoiceFunctionInner` (struct)
- `ElevenLabs.OpenAITracingConfiguration` (struct)
- `ElevenLabs.OpenAITurnDetection` (struct)
- `ElevenLabs.OpenAITurnDetection.Eagerness` (enum)
- `ElevenLabs.OpenAITurnDetection.TypeValue` (enum)
- `ElevenLabs.OpenOutcome` (struct)
- `ElevenLabs.OpenOutcome.Status` (enum)
- `ElevenLabs.OptInSmsReminderParams` (struct)
- `ElevenLabs.OptInSmsReminderParams.SmbToolType` (enum)
- `ElevenLabs.OptOutSmsReminderParams` (struct)
- `ElevenLabs.OptOutSmsReminderParams.SmbToolType` (enum)
- `ElevenLabs.OrbAvatar` (struct)
- `ElevenLabs.OrbAvatar.TypeValue` (enum)
- `ElevenLabs.OrchestratorToolMockBehaviorConfig` (struct)
- `ElevenLabs.OrchestratorToolMockBehaviorConfig.FallbackStrategy` (enum)
- `ElevenLabs.OrchestratorToolMockBehaviorConfig.MockingStrategy` (enum)
- `ElevenLabs.OrderMediaResponse` (struct)
- `ElevenLabs.OrderSummary` (struct)
- `ElevenLabs.OrderSummary.State` (enum)
- `ElevenLabs.OwnerGetClientAppointmentsParams` (struct)
- `ElevenLabs.OwnerGetClientAppointmentsParams.SmbToolType` (enum)
- `ElevenLabs.OwnerListAssetsParams` (struct)
- `ElevenLabs.OwnerListAssetsParams.SmbToolType` (enum)
- `ElevenLabs.OwnerListLocationsParams` (struct)
- `ElevenLabs.OwnerListLocationsParams.SmbToolType` (enum)
- `ElevenLabs.OwnerListProductsParams` (struct)
- `ElevenLabs.OwnerListProductsParams.SmbToolType` (enum)
- `ElevenLabs.OwnerListServicesParams` (struct)
- `ElevenLabs.OwnerListServicesParams.SmbToolType` (enum)
- `ElevenLabs.OwnerListStaffParams` (struct)
- `ElevenLabs.OwnerListStaffParams.SmbToolType` (enum)
- `ElevenLabs.PatchWorkspaceWebhookResponseModel` (struct)
- `ElevenLabs.PauseAllCampaignsResponse` (struct)
- `ElevenLabs.PdfExportOptions` (struct)
- `ElevenLabs.PdfExportOptions.Format` (enum)
- `ElevenLabs.PendingBlocksMetadataModel` (struct)
- `ElevenLabs.PendingCancellationResponseModel` (struct)
- `ElevenLabs.PendingCancellationResponseModel.Kind` (enum)
- `ElevenLabs.PendingClipTask` (struct)
- `ElevenLabs.PendingClipTask.TypeValue` (enum)
- `ElevenLabs.PendingExternalAudiosMetadataModel` (struct)
- `ElevenLabs.PendingSubscriptionSwitchResponseModel` (struct)
- `ElevenLabs.PendingSubscriptionSwitchResponseModel.Kind` (enum)
- `ElevenLabs.PendingSubscriptionSwitchResponseModel.NextBillingPeriod` (enum)
- `ElevenLabs.PendingSubscriptionSwitchResponseModel.NextTier` (enum)
- `ElevenLabs.PhoneDestinationInput` (struct)
- `ElevenLabs.PhoneDestinationInput.TypeValue` (enum)
- `ElevenLabs.PhoneDestinationOutput` (struct)
- `ElevenLabs.PhoneDestinationOutput.TypeValue` (enum)
- `ElevenLabs.PhoneDynamicVariableDestinationInput` (struct)
- `ElevenLabs.PhoneDynamicVariableDestinationInput.TypeValue` (enum)
- `ElevenLabs.PhoneDynamicVariableDestinationOutput` (struct)
- `ElevenLabs.PhoneDynamicVariableDestinationOutput.TypeValue` (enum)
- `ElevenLabs.PhoneNumberAgentInfo` (struct)
- `ElevenLabs.PhoneNumberDynamicVariableTransferDestination` (struct)
- `ElevenLabs.PhoneNumberDynamicVariableTransferDestination.TypeValue` (enum)
- `ElevenLabs.PhoneNumberTransferDestination` (struct)
- `ElevenLabs.PhoneNumberTransferDestination.TypeValue` (enum)
- `ElevenLabs.PlaceholderBlock` (struct)
- `ElevenLabs.PlaceholderBlock.TypeValue` (enum)
- `ElevenLabs.PlainPlatformMetadata` (struct)
- `ElevenLabs.PlainPlatformMetadata.ConversationInitiationSource` (enum)
- `ElevenLabs.PlatformCategoryUsage` (struct)
- `ElevenLabs.PlayDTMFResultErrorModel` (struct)
- `ElevenLabs.PlayDTMFResultErrorModel.ResultType` (enum)
- `ElevenLabs.PlayDTMFResultErrorModel.Status` (enum)
- `ElevenLabs.PlayDTMFResultSuccessModel` (struct)
- `ElevenLabs.PlayDTMFResultSuccessModel.ResultType` (enum)
- `ElevenLabs.PlayDTMFResultSuccessModel.Status` (enum)
- `ElevenLabs.PlayDTMFToolConfig` (struct)
- `ElevenLabs.PlayDTMFToolConfig.SystemToolType` (enum)
- `ElevenLabs.PodcastBulletinModeData` (struct)
- `ElevenLabs.PodcastConversationModeData` (struct)
- `ElevenLabs.PodcastTextSource` (struct)
- `ElevenLabs.PodcastTextSource.TypeValue` (enum)
- `ElevenLabs.PodcastURLSource` (struct)
- `ElevenLabs.PodcastURLSource.TypeValue` (enum)
- `ElevenLabs.PositionInput` (struct)
- `ElevenLabs.PositionOutput` (struct)
- `ElevenLabs.PostAgentAvatarResponseModel` (struct)
- `ElevenLabs.PostCallWebhookDelivery` (struct)
- `ElevenLabs.PostCallWebhookDelivery.Reason` (enum)
- `ElevenLabs.PostCallWebhookDelivery.Status` (enum)
- `ElevenLabs.PostDialDigitsDynamicVariable` (struct)
- `ElevenLabs.PostDialDigitsDynamicVariable.TypeValue` (enum)

### ElevenLabs_Types_2

- `ElevenLabs.ASTLLMNodeInput` (enum)
- `ElevenLabs.ASTLLMNodeInput.Prompt` (struct)
- `ElevenLabs.ASTLLMNodeInput.Prompt.TypeValue` (enum)
- `ElevenLabs.ASTLLMNodeInput.ValueSchema` (struct)
- `ElevenLabs.ASTLLMNodeInput.ValueSchema.TypeValue` (enum)
- `ElevenLabs.ASTLLMNodeOutput` (struct)
- `ElevenLabs.ASTLLMNodeOutput.TypeValue` (enum)
- `ElevenLabs.ActorModel` (struct)
- `ElevenLabs.AddKnowledgeBaseResponseModel` (struct)
- `ElevenLabs.AddVoiceIVCResponseModel` (struct)
- `ElevenLabs.AgentAnalysisItemsInput` (struct)
- `ElevenLabs.AgentAnalysisItemsInput.DataCollection` (enum)
- `ElevenLabs.AgentAnalysisItemsInput.EvaluationCriteria` (enum)
- `ElevenLabs.AgentAnalysisItemsOutput` (struct)
- `ElevenLabs.AgentAnalysisItemsOutput.DataCollection` (enum)
- `ElevenLabs.AgentAnalysisItemsOutput.EvaluationCriteria` (enum)
- `ElevenLabs.AgentChatResponsePartClientEvent` (struct)
- `ElevenLabs.AgentChatResponsePartClientEvent.TypeValue` (enum)
- `ElevenLabs.AgentConfigOverrideConfig` (struct)
- `ElevenLabs.AgentDeploymentHistoryItem` (struct)
- `ElevenLabs.AgentDeploymentHistoryItem.Source` (enum)
- `ElevenLabs.AgentDeploymentRequestItem` (struct)
- `ElevenLabs.AgentIssueResponseModel` (struct)
- `ElevenLabs.AgentIssueResponseModel.Priority` (enum)
- `ElevenLabs.AgentIssueResponseModel.Source` (enum)
- `ElevenLabs.AgentIssueResponseModel.Status` (enum)
- `ElevenLabs.AgentMergeProposalResponse` (struct)
- `ElevenLabs.AgentMergeProposalResponse.Outcome` (enum)
- `ElevenLabs.AgentMessagesPersistedAgent` (struct)
- `ElevenLabs.AgentMessagesPersistedAgent.TypeValue` (enum)
- `ElevenLabs.AgentQueueingConfig` (struct)
- `ElevenLabs.AgentReasoningResponsePartClientEvent` (struct)
- `ElevenLabs.AgentReasoningResponsePartClientEvent.TypeValue` (enum)
- `ElevenLabs.AgentResponseClientEventData` (struct)
- `ElevenLabs.AgentResponseClientEventData.ResponseType` (enum)
- `ElevenLabs.AgentResponseMetadataStreamedEvent` (struct)
- `ElevenLabs.AgentResponseMetadataStreamedEvent.TypeValue` (enum)
- `ElevenLabs.AgentSummaryResponseModel` (struct)
- `ElevenLabs.AgentTestingSettings` (struct)
- `ElevenLabs.AgentToolRequestStreamedEvent` (struct)
- `ElevenLabs.AgentToolRequestStreamedEvent.TypeValue` (enum)
- `ElevenLabs.AgentToolResponseFullPayloadStreamedEvent` (struct)
- `ElevenLabs.AgentToolResponseFullPayloadStreamedEvent.TypeValue` (enum)
- `ElevenLabs.AgentToolResponseStreamedEvent` (struct)
- `ElevenLabs.AgentToolResponseStreamedEvent.TypeValue` (enum)
- `ElevenLabs.AgentVersionMetadata` (struct)
- `ElevenLabs.AlertingSettings` (struct)
- `ElevenLabs.AlertingSettings.Notifiers` (enum)
- `ElevenLabs.AlertingSettingsResponse` (struct)
- `ElevenLabs.AlertingSettingsResponse.Notifiers` (enum)
- `ElevenLabs.AnalysisCharging` (struct)
- `ElevenLabs.AnalysisProperty` (struct)
- `ElevenLabs.AnalysisProperty.ConstantValue` (enum)
- `ElevenLabs.AnalysisProperty.Llm` (enum)
- `ElevenLabs.AnalysisProperty.TypeValue` (enum)
- `ElevenLabs.ApiIntegrationWebhookOverrides` (struct)
- `ElevenLabs.ApiIntegrationWebhookOverrides.RequestHeaders` (enum)
- `ElevenLabs.ApiIntegrationWebhookOverrides.ResponseFilterMode` (enum)
- `ElevenLabs.ApiIntegrationWebhookOverrides.SchemaOverrides` (enum)
- `ElevenLabs.ArraySchema` (struct)
- `ElevenLabs.ArraySchema.TypeValue` (enum)
- `ElevenLabs.AssetListResponse` (struct)
- `ElevenLabs.AssetTranscription` (struct)
- `ElevenLabs.AssetTranscription.Status` (enum)
- `ElevenLabs.AsyncConversationMetadata` (struct)
- `ElevenLabs.AsyncConversationMetadata.DeliveryStatus` (enum)
- `ElevenLabs.AsyncConversationMetadata.PlatformMetadata` (enum)
- `ElevenLabs.AttentionPageResponse` (struct)
- `ElevenLabs.AudioAnalysisResult` (struct)
- `ElevenLabs.AudioEffectsCatalogResponseModel` (struct)
- `ElevenLabs.AudioRefChunk` (struct)
- `ElevenLabs.AudioReference` (enum)
- `ElevenLabs.AudioWithTimestampsAndVoiceSegmentsResponseModel` (struct)
- `ElevenLabs.AudioWithTimestampsResponseModel` (struct)
- `ElevenLabs.AuthConnectionDependencies` (struct)
- `ElevenLabs.AuthConnectionDependencies.McpServers` (enum)
- `ElevenLabs.AuthConnectionDependencies.Tools` (enum)
- `ElevenLabs.AuthSettings` (struct)
- `ElevenLabs.BatchSuccessResponseModelAnalysisItemAttachmentResultData` (struct)
- `ElevenLabs.BatchSuccessResponseModelAnalysisItemAttachmentResultData.Status` (enum)
- `ElevenLabs.BookingDetailRow` (struct)
- `ElevenLabs.BookingDetailRow.Label` (enum)
- `ElevenLabs.BookingDetailRow.Value` (enum)
- `ElevenLabs.BranchSyncStatus` (struct)
- `ElevenLabs.BulkOperationRowResponse` (struct)
- `ElevenLabs.BulkOperationRowResponse.Status` (enum)
- `ElevenLabs.BulkOperationSummary` (struct)
- `ElevenLabs.BulkOperationSummary.Status` (enum)
- `ElevenLabs.CallView` (struct)
- `ElevenLabs.CallView.CallResult` (enum)
- `ElevenLabs.CallView.DecisionDisposition` (enum)
- `ElevenLabs.CallView.IntentType` (enum)
- `ElevenLabs.CallView.Outcome` (enum)
- `ElevenLabs.CallView.Status` (enum)
- `ElevenLabs.CallingPeriod` (struct)
- `ElevenLabs.CallingPeriodPolicy` (struct)
- `ElevenLabs.CampaignFollowUpRequestsResponse` (struct)
- `ElevenLabs.CampaignProgressResponse` (struct)
- `ElevenLabs.CampaignSummaryCounts` (struct)
- `ElevenLabs.CaptionStyleModel` (struct)
- `ElevenLabs.CaptionStyleModel.TextAlign` (enum)
- `ElevenLabs.CaptionStyleModel.TextBlendMode` (enum)
- `ElevenLabs.CaptionStyleModel.TextStyle` (enum)
- `ElevenLabs.CaptionStyleModel.TextTransform` (enum)
- `ElevenLabs.CaptionStyleModel.TextWeight` (enum)
- `ElevenLabs.ChapterContentBlockInputModel` (struct)
- `ElevenLabs.ChapterContentBlockInputModel.SubType` (enum)
- `ElevenLabs.ChapterContentBlockResponseModel` (struct)
- `ElevenLabs.ChapterContentBlockResponseModel.Nodes` (enum)
- `ElevenLabs.ChapterSnapshotExtendedResponseModel` (struct)
- `ElevenLabs.ChapterSnapshotsResponseModel` (struct)
- `ElevenLabs.ChapterStatisticsResponseModel` (struct)
- `ElevenLabs.ClientToolCallEvent` (struct)
- `ElevenLabs.ClientToolCallEvent.TypeValue` (enum)
- `ElevenLabs.ContentConfig` (struct)
- `ElevenLabs.ContentSchema` (enum)
- `ElevenLabs.ContextUsageClientEvent` (struct)
- `ElevenLabs.ContextUsageClientEvent.TypeValue` (enum)
- `ElevenLabs.ConvAIStoredSecretDependencies` (struct)
- `ElevenLabs.ConvAIStoredSecretDependencies.Agents` (enum)
- `ElevenLabs.ConvAIStoredSecretDependencies.McpServers` (enum)
- `ElevenLabs.ConvAIStoredSecretDependencies.Tools` (enum)
- `ElevenLabs.ConversationConfigInput` (struct)
- `ElevenLabs.ConversationConfigInput.ClientEvents` (enum)
- `ElevenLabs.ConversationConfigInput.MonitoringEvents` (enum)
- `ElevenLabs.ConversationConfigOutput` (struct)
- `ElevenLabs.ConversationConfigOutput.ClientEvents` (enum)
- `ElevenLabs.ConversationConfigOutput.MonitoringEvents` (enum)
- `ElevenLabs.ObjectSchema` (struct)
- `ElevenLabs.ObjectSchema.TypeValue` (enum)
- `ElevenLabs.PostDialDigitsStatic` (struct)
- `ElevenLabs.PostDialDigitsStatic.TypeValue` (enum)
- `ElevenLabs.PostWorkspaceSecretResponseModel` (struct)
- `ElevenLabs.PostWorkspaceSecretResponseModel.TypeValue` (enum)
- `ElevenLabs.PreviewAudioDBModel` (struct)
- `ElevenLabs.Price` (struct)
- `ElevenLabs.Price.Currency` (enum)
- `ElevenLabs.ProcedureDraftRef` (struct)
- `ElevenLabs.ProcedureVersionRef` (struct)
- `ElevenLabs.ProjectCreationMetaResponseModel` (struct)
- `ElevenLabs.ProjectCreationMetaResponseModel.Status` (enum)
- `ElevenLabs.ProjectCreationMetaResponseModel.TypeValue` (enum)
- `ElevenLabs.ProjectMutedTracksResponseModel` (struct)
- `ElevenLabs.ProjectSnapshotResponseModel` (struct)
- `ElevenLabs.ProjectVideoThumbnailSheetResponseModel` (struct)
- `ElevenLabs.ProjectVoiceResponseModel` (struct)
- `ElevenLabs.PromptAgentAPIModelOverrideConfig` (struct)
- `ElevenLabs.PromptEvaluationCriteria` (struct)
- `ElevenLabs.PromptEvaluationCriteria.Llm` (enum)
- `ElevenLabs.PromptEvaluationCriteria.Scope` (enum)
- `ElevenLabs.PromptEvaluationCriteria.ScoringMode` (enum)
- `ElevenLabs.PromptEvaluationCriteria.TypeValue` (enum)
- `ElevenLabs.PromptInjectionGuardrail` (struct)
- `ElevenLabs.PronunciationDictionaryAliasRuleRequestModel` (struct)
- `ElevenLabs.PronunciationDictionaryAliasRuleRequestModel.TypeValue` (enum)
- `ElevenLabs.PronunciationDictionaryAliasRuleResponseModel` (struct)
- `ElevenLabs.PronunciationDictionaryAliasRuleResponseModel.TypeValue` (enum)
- `ElevenLabs.PronunciationDictionaryLocatorResponseModel` (struct)
- `ElevenLabs.PronunciationDictionaryPhonemeRuleRequestModel` (struct)
- `ElevenLabs.PronunciationDictionaryPhonemeRuleRequestModel.TypeValue` (enum)
- `ElevenLabs.PronunciationDictionaryPhonemeRuleResponseModel` (struct)
- `ElevenLabs.PronunciationDictionaryPhonemeRuleResponseModel.TypeValue` (enum)
- `ElevenLabs.PronunciationDictionaryRulesResponseModel` (struct)
- `ElevenLabs.PronunciationDictionaryVersionLocator` (struct)
- `ElevenLabs.PronunciationDictionaryVersionLocatorDBModel` (struct)
- `ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel` (struct)
- `ElevenLabs.PronunciationDictionaryVersionResponseModel` (struct)
- `ElevenLabs.PronunciationDictionaryVersionResponseModel.PermissionOnResource` (enum)
- `ElevenLabs.ProvisionResellerWorkspaceSubscription` (struct)
- `ElevenLabs.ProvisionResellerWorkspaceSubscription.BillingPeriod` (enum)
- `ElevenLabs.PydanticPronunciationDictionaryVersionLocator` (struct)
- `ElevenLabs.QuoteInfo` (struct)
- `ElevenLabs.RAGDocumentIndexUsage` (struct)
- `ElevenLabs.RAGIndexOverviewEmbeddingModelResponseModel` (struct)
- `ElevenLabs.RAGIndexOverviewEmbeddingModelResponseModel.Model` (enum)
- `ElevenLabs.RagChunkMetadata` (struct)
- `ElevenLabs.ReadLegalTerms` (struct)
- `ElevenLabs.ReadMetadataChapterDBModel` (struct)
- `ElevenLabs.ReaderResourceResponseModel` (struct)
- `ElevenLabs.ReaderResourceResponseModel.ResourceType` (enum)
- `ElevenLabs.ReceptionAddOn` (struct)
- `ElevenLabs.ReceptionConversationAnalysis` (struct)
- `ElevenLabs.ReceptionConversationAnalysis.Priority` (enum)
- `ElevenLabs.ReceptionConversationCallerMessage` (struct)
- `ElevenLabs.ReceptionConversationCallerMessage.Priority` (enum)
- `ElevenLabs.ReceptionConversationKnowledgeGap` (struct)
- `ElevenLabs.ReceptionConversationKnowledgeGap.Status` (enum)
- `ElevenLabs.ReceptionCustomerFacingConfigPatch` (struct)
- `ElevenLabs.ReceptionCustomerFacingConfigPatch.FirstMessageMode` (enum)
- `ElevenLabs.ReceptionCustomerFacingConfigPatch.Llm` (enum)
- `ElevenLabs.ReceptionCustomerFacingConfigPatch.ReasoningEffort` (enum)
- `ElevenLabs.ReceptionCustomerFacingConfigPatch.TurnEagerness` (enum)
- `ElevenLabs.ReceptionGroupMembership` (struct)
- `ElevenLabs.ReceptionIntakeQuestion` (struct)
- `ElevenLabs.ReceptionIntakeQuestion.Kind` (enum)
- `ElevenLabs.ReceptionKnowledgeSource` (struct)
- `ElevenLabs.ReceptionKnowledgeSource.FailureReason` (enum)
- `ElevenLabs.ReceptionKnowledgeSource.SourceType` (enum)
- `ElevenLabs.ReceptionKnowledgeSource.Status` (enum)
- `ElevenLabs.ReceptionPhoneAssignment` (struct)
- `ElevenLabs.ReceptionPhoneAssignment.DeactivationReason` (enum)
- `ElevenLabs.ReceptionPhoneAssignment.Provider` (enum)
- `ElevenLabs.ReceptionPhoneAssignment.RegulatoryNumberType` (enum)
- `ElevenLabs.ReceptionPhoneAssignment.RegulatoryStatus` (enum)
- `ElevenLabs.ReceptionProcedure` (struct)
- `ElevenLabs.ReceptionProcedureResponse` (struct)
- `ElevenLabs.ReceptionPronunciationRule` (struct)
- `ElevenLabs.ReceptionServicePromotion` (struct)
- `ElevenLabs.ReceptionServicePromotion.Target` (enum)
- `ElevenLabs.ReceptionServiceVariant` (struct)
- `ElevenLabs.ReceptionTeamInviteResponse` (struct)
- `ElevenLabs.ReceptionTeamInviteResponse.SeatType` (enum)
- `ElevenLabs.ReceptionTeamMemberResponse` (struct)
- `ElevenLabs.ReceptionTranscriptTurn` (struct)
- `ElevenLabs.ReceptionTranscriptTurn.Role` (enum)
- `ElevenLabs.ReceptionTransferRule` (struct)
- `ElevenLabs.ReceptionWidgetAppearance` (struct)
- `ElevenLabs.ReceptionWidgetAppearance.Placement` (enum)
- `ElevenLabs.ReceptionWidgetAppearance.Variant` (enum)
- `ElevenLabs.RecipientDeliveryCounts` (struct)
- `ElevenLabs.RecordingResponseModel` (struct)
- `ElevenLabs.ReferencedToolCommonModel` (struct)
- `ElevenLabs.ReferencedToolCommonModel.TypeValue` (enum)
- `ElevenLabs.RegexParameterEvaluationStrategy` (struct)
- `ElevenLabs.RegexParameterEvaluationStrategy.TypeValue` (enum)
- `ElevenLabs.RegionConfigRequest` (struct)
- `ElevenLabs.RegionConfigRequest.EdgeLocation` (enum)
- `ElevenLabs.RegionConfigRequest.RegionId` (enum)
- `ElevenLabs.RegionalProcessingSurchargeInfo` (struct)
- `ElevenLabs.RegisterForGroupSessionParams` (struct)
- `ElevenLabs.RegisterForGroupSessionParams.SmbToolType` (enum)
- `ElevenLabs.RegisterMediaResponse` (struct)
- `ElevenLabs.RemoveOrderItemResponse` (struct)
- `ElevenLabs.RemoveVoiceFromUserVoiceCollectionResponseModel` (struct)
- `ElevenLabs.RenderedUserMemoryFact` (struct)
- `ElevenLabs.ReplicateVoiceToIsolatedEnvironmentResponseModel` (struct)
- `ElevenLabs.ReportKnowledgeGapParams` (struct)
- `ElevenLabs.ReportKnowledgeGapParams.SmbToolType` (enum)
- `ElevenLabs.RequestPVCManualVerificationResponseModel` (struct)
- `ElevenLabs.RequiredConstraint` (struct)
- `ElevenLabs.ResellerChannelPoolAllowance` (struct)
- `ElevenLabs.ResellerChannelPoolAllowance.Channels` (enum)
- `ElevenLabs.ResellerChannelPoolCounter` (struct)
- `ElevenLabs.ResellerChannelPoolCounter.Channels` (enum)
- `ElevenLabs.ResellerChannelUsage` (struct)
- `ElevenLabs.ResellerChannelUsage.Channel` (enum)
- `ElevenLabs.ResellerEmailBranding` (struct)
- `ElevenLabs.ResellerEmailBranding.Language` (enum)
- `ElevenLabs.ResellerInvoiceLine` (struct)
- `ElevenLabs.ResellerInvoiceLine.Kind` (enum)
- `ElevenLabs.ResellerInvoiceSummary` (struct)
- `ElevenLabs.ResellerInvoiceSummary.Status` (enum)
- `ElevenLabs.ResellerLLMTokenUsage` (struct)
- `ElevenLabs.ResellerLLMTokenUsage.ChargeType` (enum)
- `ElevenLabs.ResellerLLMTokenUsage.Model` (enum)
- `ElevenLabs.ResellerWorkspaceOnboardingResponse` (struct)
- `ElevenLabs.ResellerWorkspaceSoftDeleteResponse` (struct)
- `ElevenLabs.ResellerWorkspaceSubscription` (struct)
- `ElevenLabs.ResellerWorkspaceSubscription.BillingPeriod` (enum)
- `ElevenLabs.ResourceAccessInfo` (struct)
- `ElevenLabs.ResourceAccessInfo.AccessSource` (enum)
- `ElevenLabs.ResourceAccessInfo.AnonymousAccessLevelOverride` (enum)
- `ElevenLabs.ResourceAccessInfo.Role` (enum)
- `ElevenLabs.ResponseFilter` (struct)
- `ElevenLabs.ResponseFilter.ContentType` (enum)
- `ElevenLabs.ResponseFilter.Mode` (enum)
- `ElevenLabs.RestoreCalendarEventParams` (struct)
- `ElevenLabs.RestoreCalendarEventParams.SmbToolType` (enum)
- `ElevenLabs.RetryPolicy` (struct)
- `ElevenLabs.RetryPolicy.IntervalPlacement` (enum)
- `ElevenLabs.RetryTriggerAction` (struct)
- `ElevenLabs.RetryTriggerAction.TypeValue` (enum)
- `ElevenLabs.ReviewResponseModel` (struct)
- `ElevenLabs.ReviewResponseModel.RejectReasons` (enum)
- `ElevenLabs.ReviewResponseModel.ReviewStatus` (enum)
- `ElevenLabs.SIPLogMessage` (struct)
- `ElevenLabs.SIPLogMessage.Direction` (enum)
- `ElevenLabs.SIPTrunkCredentialsRequestModel` (struct)
- `ElevenLabs.SIPTrunkOutboundCallResponse` (struct)
- `ElevenLabs.SIPUriDynamicVariableTransferDestination` (struct)
- `ElevenLabs.SIPUriDynamicVariableTransferDestination.TypeValue` (enum)
- `ElevenLabs.SIPUriTransferDestination` (struct)
- `ElevenLabs.SIPUriTransferDestination.TypeValue` (enum)
- `ElevenLabs.SMSConversationInfo` (struct)
- `ElevenLabs.SMSConversationInfo.Direction` (enum)
- `ElevenLabs.SafetyResponseModel` (struct)
- `ElevenLabs.SampleConfigDBModel` (struct)
- `ElevenLabs.SampleConfigDBModel.ParentType` (enum)
- `ElevenLabs.SayNodePromptMessageInput` (struct)
- `ElevenLabs.SayNodePromptMessageInput.TypeValue` (enum)
- `ElevenLabs.SayNodePromptMessageOutput` (struct)
- `ElevenLabs.SayNodePromptMessageOutput.TypeValue` (enum)
- `ElevenLabs.ScheduleGroupSessionParams` (struct)
- `ElevenLabs.ScheduleGroupSessionParams.SmbToolType` (enum)
- `ElevenLabs.ScimGroupResponseModel` (struct)
- `ElevenLabs.ScimGroupResponseModel.SeatType` (enum)
- `ElevenLabs.SearchClientsParams` (struct)
- `ElevenLabs.SearchClientsParams.SmbToolType` (enum)
- `ElevenLabs.SearchHighlightSegment` (struct)
- `ElevenLabs.SegmentCreateResponse` (struct)
- `ElevenLabs.SegmentDeleteResponse` (struct)
- `ElevenLabs.SegmentDubResponse` (struct)
- `ElevenLabs.SegmentMigrationResponse` (struct)
- `ElevenLabs.SegmentSubtitleFrame` (struct)
- `ElevenLabs.SegmentTranscriptionResponse` (struct)
- `ElevenLabs.SegmentTranslationResponse` (struct)
- `ElevenLabs.SegmentUpdateResponse` (struct)
- `ElevenLabs.SegmentedJsonExportOptions` (struct)
- `ElevenLabs.SegmentedJsonExportOptions.Format` (enum)
- `ElevenLabs.SelfSubagent` (struct)
- `ElevenLabs.SelfSubagent.ExecutionMode` (enum)
- `ElevenLabs.SendCustomEmailParams` (struct)
- `ElevenLabs.SendCustomEmailParams.SmbToolType` (enum)
- `ElevenLabs.SentimentAggregate` (struct)
- `ElevenLabs.SetBookingSlugParams` (struct)
- `ElevenLabs.SetBookingSlugParams.SmbToolType` (enum)
- `ElevenLabs.SfxSourceContext` (struct)
- `ElevenLabs.SfxSourceContext.SourceType` (enum)
- `ElevenLabs.ShareOptionResponseModel` (struct)
- `ElevenLabs.ShareOptionResponseModel.TypeValue` (enum)
- `ElevenLabs.SimilarVoice` (struct)
- `ElevenLabs.SimilarVoice.Category` (enum)
- `ElevenLabs.SimulationToolMockBehaviorConfig` (struct)
- `ElevenLabs.SimulationToolMockBehaviorConfig.FallbackStrategy` (enum)
- `ElevenLabs.SimulationToolMockBehaviorConfig.MockingStrategy` (enum)
- `ElevenLabs.SingleTestRunRequestModel` (struct)
- `ElevenLabs.SingleUseTokenResponseModel` (struct)
- `ElevenLabs.SipUriDestinationInput` (struct)
- `ElevenLabs.SipUriDestinationInput.TypeValue` (enum)
- `ElevenLabs.SipUriDestinationOutput` (struct)
- `ElevenLabs.SipUriDestinationOutput.TypeValue` (enum)
- `ElevenLabs.SipUriDynamicVariableDestinationInput` (struct)
- `ElevenLabs.SipUriDynamicVariableDestinationInput.TypeValue` (enum)
- `ElevenLabs.SipUriDynamicVariableDestinationOutput` (struct)
- `ElevenLabs.SipUriDynamicVariableDestinationOutput.TypeValue` (enum)
- `ElevenLabs.SkipTurnToolConfig` (struct)
- `ElevenLabs.SkipTurnToolConfig.SystemToolType` (enum)
- `ElevenLabs.SkipTurnToolResponseModel` (struct)
- `ElevenLabs.SkipTurnToolResponseModel.ResultType` (enum)
- `ElevenLabs.SkipTurnToolResponseModel.Status` (enum)
- `ElevenLabs.SlackPlatformMetadata` (struct)
- `ElevenLabs.SlackPlatformMetadata.ConversationInitiationSource` (enum)
- `ElevenLabs.SoftTimeoutConfig` (struct)
- `ElevenLabs.SoftTimeoutConfigOverride` (struct)
- `ElevenLabs.SoftTimeoutConfigOverrideConfig` (struct)
- `ElevenLabs.SoftTimeoutConfigWorkflowOverride` (struct)
- `ElevenLabs.SongSourceContext` (struct)
- `ElevenLabs.SongSourceContext.SourceType` (enum)
- `ElevenLabs.SpeakerAudioResponseModel` (struct)
- `ElevenLabs.SpeakerCreatedResponse` (struct)
- `ElevenLabs.SpeakerUpdatedResponse` (struct)
- `ElevenLabs.SpeechEngineAuthConfig` (struct)
- `ElevenLabs.SpeechEngineConversationInitiationClientDataConfig` (struct)
- `ElevenLabs.SpeechEnginePublicJwk` (struct)
- `ElevenLabs.SpeechEnginePublicJwk.Alg` (enum)
- `ElevenLabs.SpeechEnginePublicJwk.Kty` (enum)
- `ElevenLabs.SpeechEnginePublicJwk.Use` (enum)
- `ElevenLabs.SpeechToTextCharacterResponseModel` (struct)
- `ElevenLabs.SpeechToTextWebhookResponseModel` (struct)
- `ElevenLabs.SrtExportOptions` (struct)
- `ElevenLabs.SrtExportOptions.Format` (enum)
- `ElevenLabs.StartPVCVoiceTrainingResponseModel` (struct)
- `ElevenLabs.StartProcedureToolResultErrorModel` (struct)
- `ElevenLabs.StartProcedureToolResultErrorModel.ResultType` (enum)
- `ElevenLabs.StartProcedureToolResultErrorModel.Status` (enum)
- `ElevenLabs.StartProcedureToolResultSuccessModel` (struct)
- `ElevenLabs.StartProcedureToolResultSuccessModel.ResultType` (enum)
- `ElevenLabs.StartProcedureToolResultSuccessModel.Status` (enum)
- `ElevenLabs.StartSpeakerSeparationResponseModel` (struct)
- `ElevenLabs.StaticAssetReference` (struct)
- `ElevenLabs.StaticAssetReference.TypeValue` (enum)
- `ElevenLabs.StopAllCampaignsResponse` (struct)
- `ElevenLabs.StopConversationTurnRequest` (struct)
- `ElevenLabs.StoredUsagePlatformLimit` (struct)
- `ElevenLabs.StringSchema` (struct)
- `ElevenLabs.StringSchema.TypeValue` (enum)
- `ElevenLabs.StudioAgentToolSettingsModel` (struct)
- `ElevenLabs.StudioClipLocator` (struct)
- `ElevenLabs.StudioClipLocator.ClipType` (enum)
- `ElevenLabs.StudioTextStyleOutlineModel` (struct)
- `ElevenLabs.StudioTextStyleShadowModel` (struct)
- `ElevenLabs.SubmitBusinessInfoParams` (struct)
- `ElevenLabs.SubmitBusinessInfoParams.SmbToolType` (enum)
- `ElevenLabs.SubmitOrderResponse` (struct)
- `ElevenLabs.SubmitOrderResponse.State` (enum)
- `ElevenLabs.SubmitWhatsAppTemplateRef` (struct)
- `ElevenLabs.SuggestedAudioTag` (struct)
- `ElevenLabs.SupportedVoice` (struct)
- `ElevenLabs.SupportedVoice.ModelFamily` (enum)
- `ElevenLabs.SuppressLeadResponse` (struct)
- `ElevenLabs.SyncSlackRequestersResponse` (struct)
- `ElevenLabs.SyntheticVoiceGuardrail` (struct)
- `ElevenLabs.TTSConversationalConfigOverrideConfig` (struct)
- `ElevenLabs.TeamInviteRequest` (struct)
- `ElevenLabs.TeamInviteRequest.Role` (enum)
- `ElevenLabs.TeamInviteResult` (struct)
- `ElevenLabs.TeamInviteResult.Outcome` (enum)
- `ElevenLabs.TemplateAudioOutput` (struct)
- `ElevenLabs.TemplateAudioOutput.FailureReason` (enum)
- `ElevenLabs.TemplateAudioOutput.Status` (enum)
- `ElevenLabs.TemplateAudioOutput.TypeValue` (enum)
- `ElevenLabs.TemplateBooleanOutput` (struct)
- `ElevenLabs.TemplateBooleanOutput.FailureReason` (enum)
- `ElevenLabs.TemplateBooleanOutput.Status` (enum)
- `ElevenLabs.TemplateBooleanOutput.TypeValue` (enum)
- `ElevenLabs.TemplateImageOutput` (struct)
- `ElevenLabs.TemplateImageOutput.FailureReason` (enum)
- `ElevenLabs.TemplateImageOutput.Status` (enum)
- `ElevenLabs.TemplateImageOutput.TypeValue` (enum)
- `ElevenLabs.TemplateIntegerOutput` (struct)
- `ElevenLabs.TemplateIntegerOutput.FailureReason` (enum)
- `ElevenLabs.TemplateIntegerOutput.Status` (enum)
- `ElevenLabs.TemplateIntegerOutput.TypeValue` (enum)
- `ElevenLabs.TemplateNumberOutput` (struct)
- `ElevenLabs.TemplateNumberOutput.FailureReason` (enum)
- `ElevenLabs.TemplateNumberOutput.Status` (enum)
- `ElevenLabs.TemplateNumberOutput.TypeValue` (enum)
- `ElevenLabs.TemplateStringOutput` (struct)
- `ElevenLabs.TemplateStringOutput.FailureReason` (enum)
- `ElevenLabs.TemplateStringOutput.Status` (enum)
- `ElevenLabs.TemplateStringOutput.TypeValue` (enum)
- `ElevenLabs.TemplateVideoOutput` (struct)
- `ElevenLabs.TemplateVideoOutput.FailureReason` (enum)
- `ElevenLabs.TemplateVideoOutput.Status` (enum)
- `ElevenLabs.TemplateVideoOutput.TypeValue` (enum)
- `ElevenLabs.TestConditionRationaleCommonModel` (struct)
- `ElevenLabs.TestRunMetadata` (struct)
- `ElevenLabs.TestRunMetadata.TestType` (enum)
- `ElevenLabs.TestRunResultBucket` (struct)
- `ElevenLabs.TestRunResultBucket.Status` (enum)
- `ElevenLabs.TestToolResultModel` (struct)
- `ElevenLabs.TestToolResultModel.ResultType` (enum)
- `ElevenLabs.TestToolResultModel.Status` (enum)
- `ElevenLabs.TestsFeatureUsageCommonModel` (struct)
- `ElevenLabs.TextBlock` (struct)
- `ElevenLabs.TextBlock.TypeValue` (enum)
- `ElevenLabs.TextContentPart` (struct)
- `ElevenLabs.TextContentPart.TypeValue` (enum)
- `ElevenLabs.TextOutputItem` (struct)
- `ElevenLabs.TextOutputItem.Role` (enum)
- `ElevenLabs.TextOutputItem.TypeValue` (enum)
- `ElevenLabs.ThresholdGuardrail` (struct)
- `ElevenLabs.TicketAIAgentAssigneeRequest` (struct)
- `ElevenLabs.TicketAIAgentAssigneeRequest.TypeValue` (enum)
- `ElevenLabs.TicketAIAgentAssigneeResponse` (struct)
- `ElevenLabs.TicketAIAgentAssigneeResponse.TypeValue` (enum)
- `ElevenLabs.TicketEventAIAgentAuthorResponse` (struct)
- `ElevenLabs.TicketEventAIAgentAuthorResponse.TypeValue` (enum)
- `ElevenLabs.TicketEventHumanAgentAuthorResponse` (struct)
- `ElevenLabs.TicketEventHumanAgentAuthorResponse.TypeValue` (enum)
- `ElevenLabs.TicketEventRequesterAuthorResponse` (struct)
- `ElevenLabs.TicketEventRequesterAuthorResponse.TypeValue` (enum)
- `ElevenLabs.TicketEventThirdPartyAuthorResponse` (struct)
- `ElevenLabs.TicketEventThirdPartyAuthorResponse.TypeValue` (enum)
- `ElevenLabs.TicketHumanAgentAssigneeRequest` (struct)
- `ElevenLabs.TicketHumanAgentAssigneeRequest.TypeValue` (enum)
- `ElevenLabs.TicketHumanAgentAssigneeResponse` (struct)
- `ElevenLabs.TicketHumanAgentAssigneeResponse.TypeValue` (enum)
- `ElevenLabs.TicketHumanAgentAuthorRequest` (struct)
- `ElevenLabs.TicketHumanAgentAuthorRequest.TypeValue` (enum)
- `ElevenLabs.TicketRequesterAuthorRequest` (struct)
- `ElevenLabs.TicketRequesterAuthorRequest.TypeValue` (enum)
- `ElevenLabs.TicketRequesterByEmailRequest` (struct)
- `ElevenLabs.TicketRequesterByEmailRequest.TypeValue` (enum)
- `ElevenLabs.TicketRequesterBySlackRequest` (struct)
- `ElevenLabs.TicketRequesterBySlackRequest.TypeValue` (enum)
- `ElevenLabs.TicketRequesterByUserIdRequest` (struct)
- `ElevenLabs.TicketRequesterByUserIdRequest.TypeValue` (enum)
- `ElevenLabs.TicketRequesterResponse` (struct)
- `ElevenLabs.TicketSLAPolicyTargetInput` (struct)
- `ElevenLabs.TicketSLAPolicyTargetInput.Metric` (enum)
- `ElevenLabs.TicketSLAPolicyTargetInput.Priority` (enum)
- `ElevenLabs.TicketSLAPolicyTargetOutput` (struct)
- `ElevenLabs.TicketSLAPolicyTargetOutput.Metric` (enum)
- `ElevenLabs.TicketSLAPolicyTargetOutput.Priority` (enum)
- `ElevenLabs.TicketSLASummaryResponse` (struct)
- `ElevenLabs.TicketSLASummaryResponse.Metric` (enum)
- `ElevenLabs.TicketSubscriberRequest` (struct)
- `ElevenLabs.TicketSubscriberRequest.TypeValue` (enum)
- `ElevenLabs.TicketSubscriberResponse` (struct)
- `ElevenLabs.TicketSubscriberResponse.TypeValue` (enum)
- `ElevenLabs.TicketTagResponse` (struct)
- `ElevenLabs.TimeRange` (struct)
- `ElevenLabs.TimeRangeModel` (struct)
- `ElevenLabs.ToDialogueSettingsResponseModel` (struct)
- `ElevenLabs.TokenResponseModel` (struct)
- `ElevenLabs.ToolAnnotations` (struct)
- `ElevenLabs.ToolExecution` (struct)
- `ElevenLabs.ToolExecution.TaskSupport` (enum)
- `ElevenLabs.ToolMockConfig` (struct)
- `ElevenLabs.ToolUsageStatsResponseModel` (struct)
- `ElevenLabs.TopicEvaluationCriteriaAggregate` (struct)
- `ElevenLabs.TranscriptEditError` (struct)
- `ElevenLabs.TranscriptEditError.ErrorType` (enum)
- `ElevenLabs.TranscriptEditError.Kind` (enum)
- `ElevenLabs.TranscriptionOrderItemRequest` (struct)
- `ElevenLabs.TranscriptionOrderItemRequest.Kind` (enum)
- `ElevenLabs.TransferBranchInfoConfigured` (struct)
- `ElevenLabs.TransferBranchInfoConfigured.BranchReason` (enum)
- `ElevenLabs.TransferBranchInfoDefaultingToMain` (struct)
- `ElevenLabs.TransferBranchInfoDefaultingToMain.BranchReason` (enum)
- `ElevenLabs.TransferBranchInfoTrafficSplit` (struct)
- `ElevenLabs.TransferBranchInfoTrafficSplit.BranchReason` (enum)
- `ElevenLabs.TransferToAgentToolResultErrorModel` (struct)
- `ElevenLabs.TransferToAgentToolResultErrorModel.ResultType` (enum)
- `ElevenLabs.TransferToAgentToolResultErrorModel.Status` (enum)
- `ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel` (struct)
- `ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.ResultType` (enum)
- `ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.Status` (enum)
- `ElevenLabs.TransferToNumberResultErrorModel` (struct)
- `ElevenLabs.TransferToNumberResultErrorModel.ResultType` (enum)
- `ElevenLabs.TransferToNumberResultErrorModel.Status` (enum)
- `ElevenLabs.TransferToNumberResultExotelSuccessModel` (struct)
- `ElevenLabs.TransferToNumberResultExotelSuccessModel.ResultType` (enum)
- `ElevenLabs.TransferToNumberResultExotelSuccessModel.Status` (enum)
- `ElevenLabs.TransferToNumberResultSipSuccessModel` (struct)
- `ElevenLabs.TransferToNumberResultSipSuccessModel.ResultType` (enum)
- `ElevenLabs.TransferToNumberResultSipSuccessModel.Status` (enum)
- `ElevenLabs.TransferToNumberResultTwilioSuccessModel` (struct)
- `ElevenLabs.TransferToNumberResultTwilioSuccessModel.ResultType` (enum)
- `ElevenLabs.TransferToNumberResultTwilioSuccessModel.Status` (enum)
- `ElevenLabs.TranslatedString` (struct)
- `ElevenLabs.TriggerUserVerificationParams` (struct)
- `ElevenLabs.TriggerUserVerificationParams.SmbToolType` (enum)
- `ElevenLabs.TtsVoiceSettings` (struct)
- `ElevenLabs.TurnCommentRequestModel` (struct)
- `ElevenLabs.TurnCommentResponseModel` (struct)
- `ElevenLabs.TwilioMachineDetectionRule` (struct)
- `ElevenLabs.TwilioMachineDetectionRule.Action` (enum)
- `ElevenLabs.TwilioMachineDetectionRule.AnsweredBy` (enum)
- `ElevenLabs.TwilioOutboundCallResponse` (struct)
- `ElevenLabs.TxtExportOptions` (struct)
- `ElevenLabs.TxtExportOptions.Format` (enum)
- `ElevenLabs.URLAvatar` (struct)
- `ElevenLabs.URLAvatar.TypeValue` (enum)
- `ElevenLabs.UUITransferConfig` (struct)
- `ElevenLabs.UUITransferConfig.ProtocolDiscriminatorMode` (enum)
- `ElevenLabs.UnitTestGuardrailTriggerEvaluationModel` (struct)
- `ElevenLabs.UnitTestGuardrailTriggerEvaluationModel.TypeValue` (enum)
- `ElevenLabs.UnitTestWorkflowNodeTransitionEvaluationNodeId` (struct)
- `ElevenLabs.UnitTestWorkflowNodeTransitionEvaluationNodeId.TypeValue` (enum)
- `ElevenLabs.UpdateAgentConfigParams` (struct)
- `ElevenLabs.UpdateAgentConfigParams.SmbToolType` (enum)
- `ElevenLabs.UpdateAgentProcedureParams` (struct)
- `ElevenLabs.UpdateAgentProcedureParams.SmbToolType` (enum)
- `ElevenLabs.UpdateAgentRuleParams` (struct)
- `ElevenLabs.UpdateAgentRuleParams.SmbToolType` (enum)
- `ElevenLabs.UpdateAssetParams` (struct)
- `ElevenLabs.UpdateAssetParams.SmbToolType` (enum)
- `ElevenLabs.UpdateBasicAuthRequest` (struct)
- `ElevenLabs.UpdateBasicAuthRequest.AuthType` (enum)
- `ElevenLabs.UpdateBearerAuthRequest` (struct)
- `ElevenLabs.UpdateBearerAuthRequest.AuthType` (enum)
- `ElevenLabs.UpdateBookingPageAppearanceParams` (struct)
- `ElevenLabs.UpdateBookingPageAppearanceParams.SmbToolType` (enum)
- `ElevenLabs.UpdateBookingPageSettingsParams` (struct)
- `ElevenLabs.UpdateBookingPageSettingsParams.SmbToolType` (enum)
- `ElevenLabs.UpdateBusinessInfoParams` (struct)
- `ElevenLabs.UpdateBusinessInfoParams.SmbToolType` (enum)
- `ElevenLabs.UpdateCalendarEventParams` (struct)
- `ElevenLabs.UpdateCalendarEventParams.SmbToolType` (enum)
- `ElevenLabs.UpdateClientParams` (struct)
- `ElevenLabs.UpdateClientParams.SmbToolType` (enum)
- `ElevenLabs.UpdateGroupSessionSeatsParams` (struct)
- `ElevenLabs.UpdateGroupSessionSeatsParams.SmbToolType` (enum)
- `ElevenLabs.UpdateHolidayParams` (struct)
- `ElevenLabs.UpdateHolidayParams.SmbToolType` (enum)
- `ElevenLabs.UpdateLocationParams` (struct)
- `ElevenLabs.UpdateLocationParams.SmbToolType` (enum)
- `ElevenLabs.UpdateMTLSAuthRequest` (struct)
- `ElevenLabs.UpdateMTLSAuthRequest.AuthType` (enum)
- `ElevenLabs.UpdateMemberUsageLimitResponseModel` (struct)
- `ElevenLabs.UpdateOAuth2ClientCredsRequest` (struct)
- `ElevenLabs.UpdateOAuth2ClientCredsRequest.AuthType` (enum)
- `ElevenLabs.UpdateOAuth2JWTRequest` (struct)
- `ElevenLabs.UpdateOAuth2JWTRequest.Algorithm` (enum)
- `ElevenLabs.UpdateOAuth2JWTRequest.AuthType` (enum)
- `ElevenLabs.UpdateOAuth2JWTRequest.JwtUsage` (enum)
- `ElevenLabs.UpdateOAuth2JWTRequest.TokenResponseField` (enum)
- `ElevenLabs.UpdateOrderParams` (struct)
- `ElevenLabs.UpdateOrderParams.SmbToolType` (enum)
- `ElevenLabs.UpdateOrderRequest` (struct)
- `ElevenLabs.UpdateOrderResponse` (struct)
- `ElevenLabs.UpdateProductParams` (struct)
- `ElevenLabs.UpdateProductParams.SmbToolType` (enum)
- `ElevenLabs.UpdateServiceParams` (struct)
- `ElevenLabs.UpdateServiceParams.SmbToolType` (enum)
- `ElevenLabs.UpdateStaffParams` (struct)
- `ElevenLabs.UpdateStaffParams.SmbToolType` (enum)
- `ElevenLabs.UpdateStateToolErrorModelInput` (struct)
- `ElevenLabs.UpdateStateToolErrorModelInput.ResultType` (enum)
- `ElevenLabs.UpdateStateToolErrorModelInput.Status` (enum)
- `ElevenLabs.UpdateStateToolErrorModelOutput` (struct)
- `ElevenLabs.UpdateStateToolErrorModelOutput.ResultType` (enum)
- `ElevenLabs.UpdateStateToolErrorModelOutput.Status` (enum)
- `ElevenLabs.UpdateStateToolSuccessModelInput` (struct)
- `ElevenLabs.UpdateStateToolSuccessModelInput.ResultType` (enum)
- `ElevenLabs.UpdateStateToolSuccessModelInput.Status` (enum)
- `ElevenLabs.UpdateStateToolSuccessModelOutput` (struct)
- `ElevenLabs.UpdateStateToolSuccessModelOutput.ResultType` (enum)
- `ElevenLabs.UpdateStateToolSuccessModelOutput.Status` (enum)
- `ElevenLabs.UpdateTransferRuleParams` (struct)
- `ElevenLabs.UpdateTransferRuleParams.SmbToolType` (enum)
- `ElevenLabs.UpdateWorkspaceGroupUsageLimitResponseModel` (struct)
- `ElevenLabs.UpdateWorkspaceMemberResponseModel` (struct)
- `ElevenLabs.UrlModel` (struct)
- `ElevenLabs.UsageCharactersResponseModel` (struct)
- `ElevenLabs.UserFeedback` (struct)
- `ElevenLabs.UserFeedback.Score` (enum)
- `ElevenLabs.UserModel` (struct)
- `ElevenLabs.UserVoiceCollectionResponseModel` (struct)
- `ElevenLabs.UserVoiceCollectionResponseModel.PermissionOnResource` (enum)
- `ElevenLabs.UtteranceResponseModel` (struct)
- `ElevenLabs.VADConfig` (struct)
- `ElevenLabs.VADConfigWorkflowOverride` (struct)
- `ElevenLabs.ValidateUserVerificationCodeParams` (struct)
- `ElevenLabs.ValidateUserVerificationCodeParams.SmbToolType` (enum)
- `ElevenLabs.VerifiedVoiceLanguageResponseModel` (struct)
- `ElevenLabs.VerifyPVCVoiceCaptchaResponseModel` (struct)
- `ElevenLabs.VideoKeyMoment` (struct)
- `ElevenLabs.VideoSchema` (struct)
- `ElevenLabs.VideoSchema.TypeValue` (enum)
- `ElevenLabs.VideoSegment` (struct)
- `ElevenLabs.VideoSubject` (struct)
- `ElevenLabs.VisitedAgentRef` (struct)
- `ElevenLabs.VoiceAccentResponseModel` (struct)
- `ElevenLabs.VoiceMailDetectionResultSuccessModel` (struct)
- `ElevenLabs.VoiceMailDetectionResultSuccessModel.ResultType` (enum)
- `ElevenLabs.VoiceMailDetectionResultSuccessModel.Status` (enum)
- `ElevenLabs.VoicePreviewResponseModel` (struct)
- `ElevenLabs.VoiceReference` (struct)
- `ElevenLabs.VoiceReference.TypeValue` (enum)
- `ElevenLabs.VoiceSamplePreviewResponseModel` (struct)
- `ElevenLabs.VoiceSampleVisualWaveformResponseModel` (struct)
- `ElevenLabs.VoiceSchema` (struct)
- `ElevenLabs.VoiceSchema.TypeValue` (enum)
- `ElevenLabs.VoiceSegment` (struct)
- `ElevenLabs.VoiceSettings` (struct)
- `ElevenLabs.VoiceSettingsResponseModel` (struct)
- `ElevenLabs.VoiceSharingModerationCheckResponseModel` (struct)
- `ElevenLabs.VoiceStatisticsResponseModel` (struct)
- `ElevenLabs.VoicemailDetectionToolConfig` (struct)
- `ElevenLabs.VoicemailDetectionToolConfig.SystemToolType` (enum)
- `ElevenLabs.VoicesNotPermittedWarning` (struct)
- `ElevenLabs.VoicesNotPermittedWarning.TypeValue` (enum)
- `ElevenLabs.WatermarkDetails` (struct)
- `ElevenLabs.WebhookHMACSettings` (struct)
- `ElevenLabs.WebhookHMACSettings.AuthType` (enum)
- `ElevenLabs.WebhookSendResultResponseModel` (struct)
- `ElevenLabs.WebhookSendResultResponseModel.Outcome` (enum)
- `ElevenLabs.WebhookTargetAll` (struct)
- `ElevenLabs.WebhookTargetAll.TypeValue` (enum)
- `ElevenLabs.WebhookTargetIds` (struct)
- `ElevenLabs.WebhookTargetIds.TypeValue` (enum)
- `ElevenLabs.WelcomeEmailPreview` (struct)
- `ElevenLabs.WhatsAppCallPermissionRequest` (struct)
- `ElevenLabs.WhatsAppCallPermissionRequest.State` (enum)
- `ElevenLabs.WhatsAppOpeningMessage` (struct)
- `ElevenLabs.WhatsAppOutboundCallResponse` (struct)
- `ElevenLabs.WhatsAppOutboundMessageResponse` (struct)
- `ElevenLabs.WhatsAppRecipient` (struct)
- `ElevenLabs.WhatsAppTemplateComponentButton` (struct)
- `ElevenLabs.WhatsAppTemplateDocumentParamDetails` (struct)
- `ElevenLabs.WhatsAppTemplateImageParamDetails` (struct)
- `ElevenLabs.WhatsAppTemplateLocationParamDetails` (struct)
- `ElevenLabs.WhatsAppTemplateTextParam` (struct)
- `ElevenLabs.WhatsAppTemplateTextParam.TypeValue` (enum)
- `ElevenLabs.WhatsAppVoiceConfig` (struct)
- `ElevenLabs.WhatsAppVoiceConfig.Mode` (enum)
- `ElevenLabs.WidgetEndFeedbackConfig` (struct)
- `ElevenLabs.WidgetEndFeedbackConfig.TypeValue` (enum)
- `ElevenLabs.WidgetStyles` (struct)
- `ElevenLabs.WidgetTermsTranslation` (struct)
- `ElevenLabs.WidgetTextContents` (struct)
- `ElevenLabs.WidgetTextContentsTranslation` (struct)
- `ElevenLabs.WordTimestamp` (struct)
- `ElevenLabs.WorkflowLLMConditionModelInput` (struct)
- `ElevenLabs.WorkflowLLMConditionModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowLLMConditionModelOutput` (struct)
- `ElevenLabs.WorkflowLLMConditionModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowResultConditionModelInput` (struct)
- `ElevenLabs.WorkflowResultConditionModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowResultConditionModelOutput` (struct)
- `ElevenLabs.WorkflowResultConditionModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowToolEdgeStepModel` (struct)
- `ElevenLabs.WorkflowToolEdgeStepModel.TypeValue` (enum)
- `ElevenLabs.WorkflowToolMaxIterationsExceededStepModel` (struct)
- `ElevenLabs.WorkflowToolMaxIterationsExceededStepModel.TypeValue` (enum)
- `ElevenLabs.WorkflowUnconditionalModelInput` (struct)
- `ElevenLabs.WorkflowUnconditionalModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowUnconditionalModelOutput` (struct)
- `ElevenLabs.WorkflowUnconditionalModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkspaceAnalyticsQueryResponseModel` (struct)
- `ElevenLabs.WorkspaceAnalyticsQueryResponseModel.ColumnTypes` (enum)
- `ElevenLabs.WorkspaceAnalyticsQueryResponseModel.ColumnUnits` (enum)
- `ElevenLabs.WorkspaceAnalyticsQueryResponseModel.Rows` (enum)
- `ElevenLabs.WorkspaceCreateApiKeyResponseModel` (struct)
- `ElevenLabs.WorkspaceCreateServiceAccountResponseModel` (struct)
- `ElevenLabs.WorkspaceCreateWebhookResponseModel` (struct)
- `ElevenLabs.WorkspaceGroupByNameResponseModel` (struct)
- `ElevenLabs.WorkspaceMemberResponseModel` (struct)
- `ElevenLabs.WorkspaceMemberResponseModel.SeatType` (enum)
- `ElevenLabs.WorkspaceUserMemorySettings` (struct)
- `ElevenLabs.WorkspaceWebhookUsageResponseModel` (struct)
- `ElevenLabs.WorkspaceWebhookUsageResponseModel.UsageType` (enum)
- `ElevenLabs.ZendeskPlatformMetadata` (struct)
- `ElevenLabs.ZendeskPlatformMetadata.ConversationInitiationSource` (enum)

### ElevenLabs_Types_3

- `ElevenLabs.ConversationConfigWorkflowOverrideInput` (struct)
- `ElevenLabs.ConversationConfigWorkflowOverrideInput.ClientEvents` (enum)
- `ElevenLabs.ConversationConfigWorkflowOverrideInput.MonitoringEvents` (enum)
- `ElevenLabs.ConversationConfigWorkflowOverrideOutput` (struct)
- `ElevenLabs.ConversationConfigWorkflowOverrideOutput.ClientEvents` (enum)
- `ElevenLabs.ConversationConfigWorkflowOverrideOutput.MonitoringEvents` (enum)
- `ElevenLabs.ConversationGroupResponseModel` (struct)
- `ElevenLabs.ConversationHistoryBatchCallModel` (struct)
- `ElevenLabs.ConversationHistoryMultivoiceMessageModel` (struct)
- `ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel` (struct)
- `ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsInput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsInput.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput.TypeValue` (enum)
- `ElevenLabs.ConversationInitiationClientDataWebhook` (struct)
- `ElevenLabs.ConversationInitiationClientDataWebhook.RequestHeaders` (enum)
- `ElevenLabs.ConversationSummaryResponseModel` (struct)
- `ElevenLabs.ConversationSummaryResponseModel.CallSuccessful` (enum)
- `ElevenLabs.ConversationSummaryResponseModel.ConversationInitiationSource` (enum)
- `ElevenLabs.ConversationSummaryResponseModel.Direction` (enum)
- `ElevenLabs.ConversationSummaryResponseModel.Status` (enum)
- `ElevenLabs.ConversationTTSUsageModel` (struct)
- `ElevenLabs.ConversationTurn` (struct)
- `ElevenLabs.ConversationTurn.Status` (enum)
- `ElevenLabs.ConversationTurnMetrics` (struct)
- `ElevenLabs.ConversationUserResponseModel` (struct)
- `ElevenLabs.CreateAuthConnectionEnvironmentVariableRequest` (struct)
- `ElevenLabs.CreateAuthConnectionEnvironmentVariableRequest.TypeValue` (enum)
- `ElevenLabs.CreateCrawlJobResponseModel` (struct)
- `ElevenLabs.CreateCrawlJobResponseModel.TypeValue` (enum)
- `ElevenLabs.CreateSecretEnvironmentVariableRequest` (struct)
- `ElevenLabs.CreateSecretEnvironmentVariableRequest.TypeValue` (enum)
- `ElevenLabs.CreateTwilioPhoneNumberRequest` (struct)
- `ElevenLabs.CreateTwilioPhoneNumberRequest.Provider` (enum)
- `ElevenLabs.CustomGuardrailConfig` (struct)
- `ElevenLabs.CustomGuardrailConfig.ExecutionMode` (enum)
- `ElevenLabs.CustomGuardrailConfig.Model` (enum)
- `ElevenLabs.CustomGuardrailConfig.ServiceTier` (enum)
- `ElevenLabs.CustomGuardrailConfig.TriggerAction` (enum)
- `ElevenLabs.CustomLLM` (struct)
- `ElevenLabs.CustomLLM.ApiKey` (enum)
- `ElevenLabs.CustomLLM.ApiType` (enum)
- `ElevenLabs.CustomLLM.AuthConnection` (enum)
- `ElevenLabs.CustomLLM.MtlsAuthConnection` (enum)
- `ElevenLabs.CustomLLM.RequestHeaders` (enum)
- `ElevenLabs.DataCollectionJsonSchemaProperty` (struct)
- `ElevenLabs.DataCollectionJsonSchemaProperty.ConstantValue` (enum)
- `ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue` (enum)
- `ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue.Choice` (enum)
- `ElevenLabs.DataCollectionValueSchema` (struct)
- `ElevenLabs.DataCollectionValueSchema.ConstantValue` (enum)
- `ElevenLabs.DataCollectionValueSchema.TypeValue` (enum)
- `ElevenLabs.DataCollectionValueSchema.TypeValue.Choice` (enum)
- `ElevenLabs.DateOverride` (struct)
- `ElevenLabs.DateOverridePolicy` (struct)
- `ElevenLabs.DirectPublishingReadResponseModel` (struct)
- `ElevenLabs.DirectPublishingReadResponseModel.DisplayMode` (enum)
- `ElevenLabs.DirectPublishingReadResponseModel.Genre` (enum)
- `ElevenLabs.DirectPublishingReadResponseModel.PayoutType` (enum)
- `ElevenLabs.DirectPublishingReadResponseModel.TargetAudience` (enum)
- `ElevenLabs.DubbedSegment` (struct)
- `ElevenLabs.DubbingBulkSourceSegmentUpdateResponse` (struct)
- `ElevenLabs.DubbingBulkTargetSegmentUpdateResponse` (struct)
- `ElevenLabs.DubbingLanguageResponse` (struct)
- `ElevenLabs.DubbingLanguageResponse.Status` (enum)
- `ElevenLabs.DubbingMetadataResponse` (struct)
- `ElevenLabs.DubbingProjectResponse` (struct)
- `ElevenLabs.DubbingProjectResponse.Status` (enum)
- `ElevenLabs.DubbingSourceSegmentUpdateResponse` (struct)
- `ElevenLabs.DubbingSourceTranscriptResponse` (struct)
- `ElevenLabs.DubbingTargetSegmentUpdateResponse` (struct)
- `ElevenLabs.DubbingTargetTranscriptResponse` (struct)
- `ElevenLabs.DubbingTranscriptWord` (struct)
- `ElevenLabs.EndProcedureToolConfig` (struct)
- `ElevenLabs.EndProcedureToolConfig.CompletionBehavior` (enum)
- `ElevenLabs.EndProcedureToolConfig.Procedures` (enum)
- `ElevenLabs.EndProcedureToolConfig.SystemToolType` (enum)
- `ElevenLabs.EnvironmentVariableResponse` (struct)
- `ElevenLabs.EnvironmentVariableResponse.TypeValue` (enum)
- `ElevenLabs.EnvironmentVariableResponse.Values` (enum)
- `ElevenLabs.EnvironmentsListResponse` (struct)
- `ElevenLabs.EvaluationSettingsInput` (struct)
- `ElevenLabs.EvaluationSettingsOutput` (struct)
- `ElevenLabs.ExotelColdBlindTransferConfigInput` (struct)
- `ElevenLabs.ExotelColdBlindTransferConfigInput.TransferDestination` (enum)
- `ElevenLabs.ExotelColdBlindTransferConfigInput.TypeValue` (enum)
- `ElevenLabs.ExotelColdBlindTransferConfigOutput` (struct)
- `ElevenLabs.ExotelColdBlindTransferConfigOutput.TransferDestination` (enum)
- `ElevenLabs.ExotelColdBlindTransferConfigOutput.TypeValue` (enum)
- `ElevenLabs.ExotelWarmTransferConfigInput` (struct)
- `ElevenLabs.ExotelWarmTransferConfigInput.TransferDestination` (enum)
- `ElevenLabs.ExotelWarmTransferConfigInput.TypeValue` (enum)
- `ElevenLabs.ExotelWarmTransferConfigOutput` (struct)
- `ElevenLabs.ExotelWarmTransferConfigOutput.TransferDestination` (enum)
- `ElevenLabs.ExotelWarmTransferConfigOutput.TypeValue` (enum)
- `ElevenLabs.ExportOptions` (enum)
- `ElevenLabs.FileContentPart` (struct)
- `ElevenLabs.FileContentPart.Source` (enum)
- `ElevenLabs.FileContentPart.TypeValue` (enum)
- `ElevenLabs.ForcedAlignmentResponseModel` (struct)
- `ElevenLabs.GetAgentLinkResponseModel` (struct)
- `ElevenLabs.GetAgentSubagentDependentsResponseModel` (struct)
- `ElevenLabs.GetAgentSubagentDependentsResponseModel.Agents` (enum)
- `ElevenLabs.GetAgentTestFolderResponseModel` (struct)
- `ElevenLabs.GetAnalysisItemDependentAgentsResponseModel` (struct)
- `ElevenLabs.GetAnalysisItemDependentAgentsResponseModel.Agents` (enum)
- `ElevenLabs.GetAudioIsolationHistoryResponseModel` (struct)
- `ElevenLabs.GetAudioNativeProjectSettingsResponseModel` (struct)
- `ElevenLabs.GetConvAIDashboardSettingsResponseModel` (struct)
- `ElevenLabs.GetConvAIDashboardSettingsResponseModel.Charts` (enum)
- `ElevenLabs.GetConversationSummaryResponseModel` (struct)
- `ElevenLabs.GetConversationSummaryResponseModel.CallSuccessful` (enum)
- `ElevenLabs.GetConversationSummaryResponseModel.Status` (enum)
- `ElevenLabs.GetConversationTagsPageResponseModel` (struct)
- `ElevenLabs.GetDocumentChunkingOverrideResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel.Agents` (enum)
- `ElevenLabs.GetKnowledgeBaseFileResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseFileResponseModel.ContentFormat` (enum)
- `ElevenLabs.GetKnowledgeBaseFileResponseModel.SupportedUsages` (enum)
- `ElevenLabs.GetKnowledgeBaseFileResponseModel.TypeValue` (enum)
- `ElevenLabs.GetKnowledgeBaseFolderResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseFolderResponseModel.SupportedUsages` (enum)
- `ElevenLabs.GetKnowledgeBaseFolderResponseModel.TypeValue` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryFileResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseSummaryFileResponseModel.DependentAgents` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryFileResponseModel.SupportedUsages` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryFileResponseModel.TypeValue` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.DependentAgents` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.SupportedUsages` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.TypeValue` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.DependentAgents` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.SupportedUsages` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.TypeValue` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryURLResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseSummaryURLResponseModel.DependentAgents` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryURLResponseModel.SupportedUsages` (enum)
- `ElevenLabs.GetKnowledgeBaseSummaryURLResponseModel.TypeValue` (enum)
- `ElevenLabs.GetKnowledgeBaseTextResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseTextResponseModel.ContentFormat` (enum)
- `ElevenLabs.GetKnowledgeBaseTextResponseModel.SupportedUsages` (enum)
- `ElevenLabs.GetKnowledgeBaseTextResponseModel.TypeValue` (enum)
- `ElevenLabs.GetKnowledgeBaseURLResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseURLResponseModel.ContentFormat` (enum)
- `ElevenLabs.GetKnowledgeBaseURLResponseModel.SupportedUsages` (enum)
- `ElevenLabs.GetKnowledgeBaseURLResponseModel.TypeValue` (enum)
- `ElevenLabs.GetPhoneNumberExotelResponseModel` (struct)
- `ElevenLabs.GetPhoneNumberExotelResponseModel.Provider` (enum)
- `ElevenLabs.GetPhoneNumberSIPTrunkResponseModel` (struct)
- `ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.LivekitStack` (enum)
- `ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.Provider` (enum)
- `ElevenLabs.GetPhoneNumberTwilioResponseModel` (struct)
- `ElevenLabs.GetPhoneNumberTwilioResponseModel.Provider` (enum)
- `ElevenLabs.GetPronunciationDictionariesMetadataResponseModel` (struct)
- `ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel` (struct)
- `ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel.PermissionOnResource` (enum)
- `ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel.Rules` (enum)
- `ElevenLabs.GetSIPLogMessagesResponse` (struct)
- `ElevenLabs.GetSecretDependenciesResponseModel` (struct)
- `ElevenLabs.GetSecretDependenciesResponseModel.Dependencies` (enum)
- `ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList` (enum)
- `ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList2` (enum)
- `ElevenLabs.GetToolDependentAgentsResponseModel` (struct)
- `ElevenLabs.GetToolDependentAgentsResponseModel.Agents` (enum)
- `ElevenLabs.GetUserVoiceCollectionsResponseModel` (struct)
- `ElevenLabs.GetVoiceAccentsResponseModel` (struct)
- `ElevenLabs.HistoryAlignmentsResponseModel` (struct)
- `ElevenLabs.HolidayResponseModel` (struct)
- `ElevenLabs.HolidayResponseModel.HolidayType` (enum)
- `ElevenLabs.HolidayResponseModel.TimeOffType` (enum)
- `ElevenLabs.HttpRequestModel` (struct)
- `ElevenLabs.IdentityPolicyInput` (struct)
- `ElevenLabs.IdentityPolicyOutput` (struct)
- `ElevenLabs.ImageAnalysisResult` (struct)
- `ElevenLabs.ImageReference` (enum)
- `ElevenLabs.InboundSIPTrunkConfigRequestModel` (struct)
- `ElevenLabs.InboundSIPTrunkConfigRequestModel.MediaEncryption` (enum)
- `ElevenLabs.InvoiceResponseModel` (struct)
- `ElevenLabs.InvoiceResponseModel.PaymentIntentStatus` (enum)
- `ElevenLabs.InvoiceResponseModel.PaymentIntentStatusses` (enum)
- `ElevenLabs.KnowledgeBaseBulkDeleteSuccessfulResponseModel` (struct)
- `ElevenLabs.KnowledgeBaseBulkDeleteSuccessfulResponseModel.Status` (enum)
- `ElevenLabs.KnowledgeBaseDocumentChunksResponseModel` (struct)
- `ElevenLabs.KnowledgeBaseRagToolResultModel` (struct)
- `ElevenLabs.KnowledgeBaseRagToolResultModel.ResultType` (enum)
- `ElevenLabs.KnowledgeBaseRagToolResultModel.Status` (enum)
- `ElevenLabs.KnowledgeBaseToolResultModel` (struct)
- `ElevenLabs.KnowledgeBaseToolResultModel.Entries` (enum)
- `ElevenLabs.KnowledgeBaseToolResultModel.ResultType` (enum)
- `ElevenLabs.KnowledgeBaseToolResultModel.Status` (enum)
- `ElevenLabs.LLMDeprecationInfoModel` (struct)
- `ElevenLabs.LLMDeprecationInfoModel.Llm` (enum)
- `ElevenLabs.LLMDeprecationInfoModel.ReplacementModel` (enum)
- `ElevenLabs.LLMInputOutputTokensUsage` (struct)
- `ElevenLabs.LLMUsageCalculatorResponseModel` (struct)
- `ElevenLabs.LanguagePairInfo` (struct)
- `ElevenLabs.LeadDetailResponse` (struct)
- `ElevenLabs.LeadDetailResponse.TerminalDisposition` (enum)
- `ElevenLabs.LeadView` (struct)
- `ElevenLabs.LeadView.TerminalDisposition` (enum)
- `ElevenLabs.LibraryVoiceResponseModel` (struct)
- `ElevenLabs.LibraryVoiceResponseModel.Category` (enum)
- `ElevenLabs.LipsyncResponse` (struct)
- `ElevenLabs.LipsyncResponse.Status` (enum)
- `ElevenLabs.ListCrawlJobsResponseModel` (struct)
- `ElevenLabs.ListOrdersResponse` (struct)
- `ElevenLabs.ListWhatsAppAccountsResponse` (struct)
- `ElevenLabs.LiteralJsonSchemaProperty` (struct)
- `ElevenLabs.LiteralJsonSchemaProperty.ConstantValue` (enum)
- `ElevenLabs.LiteralJsonSchemaProperty.TypeValue` (enum)
- `ElevenLabs.LiteralJsonSchemaProperty.TypeValue.Choice` (enum)
- `ElevenLabs.MCPToolApprovalStatus` (struct)
- `ElevenLabs.MCPToolApprovalStatus.ApprovalPolicy` (enum)
- `ElevenLabs.MCPToolApprovalStatus.State` (enum)
- `ElevenLabs.MCPToolCallClientEvent` (struct)
- `ElevenLabs.MCPToolCallClientEvent.McpToolCall` (enum)
- `ElevenLabs.MCPToolCallClientEvent.TypeValue` (enum)
- `ElevenLabs.ManualVerificationResponseModel` (struct)
- `ElevenLabs.MediaGenerationResponse` (enum)
- `ElevenLabs.MessagesSearchResult` (struct)
- `ElevenLabs.ModelResponseModel` (struct)
- `ElevenLabs.ModerationConfig` (struct)
- `ElevenLabs.MusicFinetunePageResponseModel` (struct)
- `ElevenLabs.OpenAIAudioInputConfigInput` (struct)
- `ElevenLabs.OpenAIAudioInputConfigInput.Pacing` (enum)
- `ElevenLabs.OpenAIAudioInputConfigOutput` (struct)
- `ElevenLabs.OpenAIAudioInputConfigOutput.Pacing` (enum)
- `ElevenLabs.OpenAIAudioOutputConfigInput` (struct)
- `ElevenLabs.OpenAIAudioOutputConfigOutput` (struct)
- `ElevenLabs.OpenAIToolChoiceFunction` (struct)
- `ElevenLabs.OpenAIToolChoiceFunction.TypeValue` (enum)
- `ElevenLabs.OrderDeliverablesResponse` (struct)
- `ElevenLabs.OutboundSIPTrunkConfigRequestModel` (struct)
- `ElevenLabs.OutboundSIPTrunkConfigRequestModel.EnabledCodecs` (enum)
- `ElevenLabs.OutboundSIPTrunkConfigRequestModel.MediaEncryption` (enum)
- `ElevenLabs.OutboundSIPTrunkConfigRequestModel.Transport` (enum)
- `ElevenLabs.PaginatedResultTicketRequesterResponse` (struct)
- `ElevenLabs.PaginatedResultTicketTagResponse` (struct)
- `ElevenLabs.PhoneNumberTransfer` (struct)
- `ElevenLabs.PhoneNumberTransfer.CustomSipHeaders` (enum)
- `ElevenLabs.PhoneNumberTransfer.PostDialDigits` (enum)
- `ElevenLabs.PhoneNumberTransfer.TransferDestination` (enum)
- `ElevenLabs.PhoneNumberTransfer.TransferType` (enum)
- `ElevenLabs.PlatformLimits` (struct)
- `ElevenLabs.PlatformUsage` (struct)
- `ElevenLabs.PodcastBulletinMode` (struct)
- `ElevenLabs.PodcastBulletinMode.TypeValue` (enum)
- `ElevenLabs.PodcastConversationMode` (struct)
- `ElevenLabs.PodcastConversationMode.TypeValue` (enum)
- `ElevenLabs.PostAgentHoldAudioResponseModel` (struct)
- `ElevenLabs.ProjectSnapshotExtendedResponseModel` (struct)
- `ElevenLabs.ProjectSnapshotsResponseModel` (struct)
- `ElevenLabs.PromptAgentAPIModelOverrideInput` (struct)
- `ElevenLabs.PromptAgentAPIModelOverrideInput.Llm` (enum)
- `ElevenLabs.PromptAgentAPIModelOverrideInput.ReasoningEffort` (enum)
- `ElevenLabs.PromptAgentAPIModelOverrideOutput` (struct)
- `ElevenLabs.PromptAgentAPIModelOverrideOutput.Llm` (enum)
- `ElevenLabs.PromptAgentAPIModelOverrideOutput.ReasoningEffort` (enum)
- `ElevenLabs.ProvisionResellerWorkspaceResponse` (struct)
- `ElevenLabs.RAGDocumentIndexResponseModel` (struct)
- `ElevenLabs.RAGDocumentIndexResponseModel.Model` (enum)
- `ElevenLabs.RAGDocumentIndexResponseModel.Status` (enum)
- `ElevenLabs.RAGIndexOverviewResponseModel` (struct)
- `ElevenLabs.RagConfigInput` (struct)
- `ElevenLabs.RagConfigInput.EmbeddingModel` (enum)
- `ElevenLabs.RagConfigOutput` (struct)
- `ElevenLabs.RagConfigOutput.EmbeddingModel` (enum)
- `ElevenLabs.RagConfigWorkflowOverrideInput` (struct)
- `ElevenLabs.RagConfigWorkflowOverrideInput.EmbeddingModel` (enum)
- `ElevenLabs.RagConfigWorkflowOverrideOutput` (struct)
- `ElevenLabs.RagConfigWorkflowOverrideOutput.EmbeddingModel` (enum)
- `ElevenLabs.RagRetrievalInfo` (struct)
- `ElevenLabs.RagRetrievalInfo.EmbeddingModel` (enum)
- `ElevenLabs.ReceptionConversationUsage` (struct)
- `ElevenLabs.ReceptionConversationUsage.State` (enum)
- `ElevenLabs.ReceptionCustomerFacingConfigOutput` (struct)
- `ElevenLabs.ReceptionCustomerFacingConfigOutput.FirstMessageMode` (enum)
- `ElevenLabs.ReceptionCustomerFacingConfigOutput.Llm` (enum)
- `ElevenLabs.ReceptionCustomerFacingConfigOutput.ReasoningEffort` (enum)
- `ElevenLabs.ReceptionCustomerFacingConfigOutput.TurnEagerness` (enum)
- `ElevenLabs.ReceptionProduct` (struct)
- `ElevenLabs.ReceptionProduct.AllowedFulfillmentTypes` (enum)
- `ElevenLabs.ReceptionProduct.PricingMode` (enum)
- `ElevenLabs.ReceptionPronunciationRulesResponse` (struct)
- `ElevenLabs.ReceptionResellerWorkspaceTeamResponse` (struct)
- `ElevenLabs.ReceptionService` (struct)
- `ElevenLabs.ReceptionService.Kind` (enum)
- `ElevenLabs.ReceptionService.PricingMode` (enum)
- `ElevenLabs.ReceptionService.ServiceLocation` (enum)
- `ElevenLabs.ReferenceVideo` (struct)
- `ElevenLabs.Render` (struct)
- `ElevenLabs.Render.Status` (enum)
- `ElevenLabs.Render.TypeValue` (enum)
- `ElevenLabs.RenderedUserMemoryEntity` (struct)
- `ElevenLabs.RequiredConstraints` (struct)
- `ElevenLabs.ResellerInvoiceDetail` (struct)
- `ElevenLabs.ResellerInvoiceDetail.Status` (enum)
- `ElevenLabs.ResellerInvoicesResponse` (struct)
- `ElevenLabs.ResellerPeriodCounters` (struct)
- `ElevenLabs.ResellerPeriodTier` (struct)
- `ElevenLabs.ResellerReceptionistUsage` (struct)
- `ElevenLabs.ResellerTierEconomics` (struct)
- `ElevenLabs.ResellerUpcomingPayment` (struct)
- `ElevenLabs.ResellerWorkspaceSummary` (struct)
- `ElevenLabs.ResourceMetadataResponseModel` (struct)
- `ElevenLabs.ResourceMetadataResponseModel.AnonymousAccessLevelOverride` (enum)
- `ElevenLabs.ResourceMetadataResponseModel.ResourceType` (enum)
- `ElevenLabs.SIPColdConferenceTransferConfigInput` (struct)
- `ElevenLabs.SIPColdConferenceTransferConfigInput.CustomSipHeaders` (enum)
- `ElevenLabs.SIPColdConferenceTransferConfigInput.TransferDestination` (enum)
- `ElevenLabs.SIPColdConferenceTransferConfigInput.TypeValue` (enum)
- `ElevenLabs.SIPColdConferenceTransferConfigOutput` (struct)
- `ElevenLabs.SIPColdConferenceTransferConfigOutput.CustomSipHeaders` (enum)
- `ElevenLabs.SIPColdConferenceTransferConfigOutput.TransferDestination` (enum)
- `ElevenLabs.SIPColdConferenceTransferConfigOutput.TypeValue` (enum)
- `ElevenLabs.SIPColdReferTransferConfigInput` (struct)
- `ElevenLabs.SIPColdReferTransferConfigInput.CustomSipHeaders` (enum)
- `ElevenLabs.SIPColdReferTransferConfigInput.TransferDestination` (enum)
- `ElevenLabs.SIPColdReferTransferConfigInput.TypeValue` (enum)
- `ElevenLabs.SIPColdReferTransferConfigOutput` (struct)
- `ElevenLabs.SIPColdReferTransferConfigOutput.CustomSipHeaders` (enum)
- `ElevenLabs.SIPColdReferTransferConfigOutput.TransferDestination` (enum)
- `ElevenLabs.SIPColdReferTransferConfigOutput.TypeValue` (enum)
- `ElevenLabs.SMBToolConfig` (struct)
- `ElevenLabs.SMBToolConfig.InterruptionMode` (enum)
- `ElevenLabs.SMBToolConfig.Params` (enum)
- `ElevenLabs.SMBToolConfig.PreToolSpeech` (enum)
- `ElevenLabs.SMBToolConfig.ToolCallSound` (enum)
- `ElevenLabs.SMBToolConfig.ToolCallSoundBehavior` (enum)
- `ElevenLabs.SMBToolConfig.ToolErrorHandlingMode` (enum)
- `ElevenLabs.SMBToolConfig.TypeValue` (enum)
- `ElevenLabs.SayNodeLiteralMessageInput` (struct)
- `ElevenLabs.SayNodeLiteralMessageInput.TypeValue` (enum)
- `ElevenLabs.SayNodeLiteralMessageOutput` (struct)
- `ElevenLabs.SayNodeLiteralMessageOutput.TypeValue` (enum)
- `ElevenLabs.SectionSource` (struct)
- `ElevenLabs.SimilarVoicesForSpeakerResponse` (struct)
- `ElevenLabs.SingleLanguagesResponse` (struct)
- `ElevenLabs.SingleLanguagesResponse.Kind` (enum)
- `ElevenLabs.SpeakerResponseModel` (struct)
- `ElevenLabs.SpeakerTrack` (struct)
- `ElevenLabs.SpeechEngineConfig` (struct)
- `ElevenLabs.SpeechEngineConfig.RequestHeaders` (enum)
- `ElevenLabs.SpeechEngineSummaryResponse` (struct)
- `ElevenLabs.SpeechEngineUpstreamAuthConfig` (struct)
- `ElevenLabs.SpeechToTextWordResponseModel` (struct)
- `ElevenLabs.SpeechToTextWordResponseModel.TypeValue` (enum)
- `ElevenLabs.StartProcedureToolConfig` (struct)
- `ElevenLabs.StartProcedureToolConfig.Procedures` (enum)
- `ElevenLabs.StartProcedureToolConfig.SystemToolType` (enum)
- `ElevenLabs.StreamEndedData` (struct)
- `ElevenLabs.StreamEndedData.Status` (enum)
- `ElevenLabs.StreamingAudioChunkWithTimestampsAndVoiceSegmentsResponseModel` (struct)
- `ElevenLabs.StreamingAudioChunkWithTimestampsResponseModel` (struct)
- `ElevenLabs.StudioAgentSettingsModel` (struct)
- `ElevenLabs.SubmitWhatsAppMessageConfig` (struct)
- `ElevenLabs.SubmitWhatsAppMessageConfig.Mode` (enum)
- `ElevenLabs.SubscriptionResponseModel` (struct)
- `ElevenLabs.SubscriptionResponseModel.BillingPeriod` (enum)
- `ElevenLabs.SubscriptionResponseModel.CharacterRefreshPeriod` (enum)
- `ElevenLabs.SubscriptionResponseModel.Currency` (enum)
- `ElevenLabs.SubscriptionResponseModel.MaxCreditLimitExtension` (enum)
- `ElevenLabs.SubscriptionResponseModel.Status` (enum)
- `ElevenLabs.SubtitleOrderItemRequest` (struct)
- `ElevenLabs.SubtitleOrderItemRequest.Kind` (enum)
- `ElevenLabs.TTSConversationalConfigInput` (struct)
- `ElevenLabs.TTSConversationalConfigInput.AgentOutputAudioFormat` (enum)
- `ElevenLabs.TTSConversationalConfigInput.ModelId` (enum)
- `ElevenLabs.TTSConversationalConfigInput.TextNormalisationType` (enum)
- `ElevenLabs.TTSConversationalConfigOutput` (struct)
- `ElevenLabs.TTSConversationalConfigOutput.AgentOutputAudioFormat` (enum)
- `ElevenLabs.TTSConversationalConfigOutput.ModelId` (enum)
- `ElevenLabs.TTSConversationalConfigOutput.TextNormalisationType` (enum)
- `ElevenLabs.TTSConversationalConfigOverride` (struct)
- `ElevenLabs.TTSConversationalConfigOverride.ModelId` (enum)
- `ElevenLabs.TTSConversationalConfigWorkflowOverrideInput` (struct)
- `ElevenLabs.TTSConversationalConfigWorkflowOverrideInput.AgentOutputAudioFormat` (enum)
- `ElevenLabs.TTSConversationalConfigWorkflowOverrideInput.ModelId` (enum)
- `ElevenLabs.TTSConversationalConfigWorkflowOverrideInput.TextNormalisationType` (enum)
- `ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput` (struct)
- `ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.AgentOutputAudioFormat` (enum)
- `ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.ModelId` (enum)
- `ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.TextNormalisationType` (enum)
- `ElevenLabs.TemplateArrayOutput` (struct)
- `ElevenLabs.TemplateArrayOutput.FailureReason` (enum)
- `ElevenLabs.TemplateArrayOutput.Status` (enum)
- `ElevenLabs.TemplateArrayOutput.TypeValue` (enum)
- `ElevenLabs.TemplateInputReference` (enum)
- `ElevenLabs.TemplateObjectOutput` (struct)
- `ElevenLabs.TemplateObjectOutput.FailureReason` (enum)
- `ElevenLabs.TemplateObjectOutput.Status` (enum)
- `ElevenLabs.TemplateObjectOutput.TypeValue` (enum)
- `ElevenLabs.TemplateOutput` (enum)
- `ElevenLabs.TestConditionResultCommonModel` (struct)
- `ElevenLabs.TestConditionResultCommonModel.Result` (enum)
- `ElevenLabs.TestInvocationSummaryResponseModel` (struct)
- `ElevenLabs.TestRunResultSummary` (struct)
- `ElevenLabs.TicketArchivedEventResponse` (struct)
- `ElevenLabs.TicketArchivedEventResponse.Author` (enum)
- `ElevenLabs.TicketArchivedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketArchivedEventResponse.Visibility` (enum)
- `ElevenLabs.TicketAssigneeChangedEventResponse` (struct)
- `ElevenLabs.TicketAssigneeChangedEventResponse.After` (enum)
- `ElevenLabs.TicketAssigneeChangedEventResponse.Author` (enum)
- `ElevenLabs.TicketAssigneeChangedEventResponse.Before` (enum)
- `ElevenLabs.TicketAssigneeChangedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketAssigneeChangedEventResponse.Visibility` (enum)

### ElevenLabs_Types_4

- `ElevenLabs.ASTAdditionOperatorNodeInput` (struct)
- `ElevenLabs.ASTAdditionOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTAdditionOperatorNodeOutput` (struct)
- `ElevenLabs.ASTAdditionOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTAndOperatorNodeInput` (struct)
- `ElevenLabs.ASTAndOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTAndOperatorNodeOutput` (struct)
- `ElevenLabs.ASTAndOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTConditionalOperatorNodeInput` (struct)
- `ElevenLabs.ASTConditionalOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTConditionalOperatorNodeOutput` (struct)
- `ElevenLabs.ASTConditionalOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTDivisionOperatorNodeInput` (struct)
- `ElevenLabs.ASTDivisionOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTDivisionOperatorNodeOutput` (struct)
- `ElevenLabs.ASTDivisionOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTEqualsOperatorNodeInput` (struct)
- `ElevenLabs.ASTEqualsOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTEqualsOperatorNodeOutput` (struct)
- `ElevenLabs.ASTEqualsOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTGreaterThanOperatorNodeInput` (struct)
- `ElevenLabs.ASTGreaterThanOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTGreaterThanOperatorNodeOutput` (struct)
- `ElevenLabs.ASTGreaterThanOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput` (struct)
- `ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeOutput` (struct)
- `ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTLessThanOperatorNodeInput` (struct)
- `ElevenLabs.ASTLessThanOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTLessThanOperatorNodeOutput` (struct)
- `ElevenLabs.ASTLessThanOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTLessThanOrEqualsOperatorNodeInput` (struct)
- `ElevenLabs.ASTLessThanOrEqualsOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTLessThanOrEqualsOperatorNodeOutput` (struct)
- `ElevenLabs.ASTLessThanOrEqualsOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTMultiplicationOperatorNodeInput` (struct)
- `ElevenLabs.ASTMultiplicationOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTMultiplicationOperatorNodeOutput` (struct)
- `ElevenLabs.ASTMultiplicationOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTNodeInput` (enum)
- `ElevenLabs.ASTNodeOutput` (enum)
- `ElevenLabs.ASTNotEqualsOperatorNodeInput` (struct)
- `ElevenLabs.ASTNotEqualsOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTNotEqualsOperatorNodeOutput` (struct)
- `ElevenLabs.ASTNotEqualsOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTOrOperatorNodeInput` (struct)
- `ElevenLabs.ASTOrOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTOrOperatorNodeOutput` (struct)
- `ElevenLabs.ASTOrOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.ASTSubtractionOperatorNodeInput` (struct)
- `ElevenLabs.ASTSubtractionOperatorNodeInput.TypeValue` (enum)
- `ElevenLabs.ASTSubtractionOperatorNodeOutput` (struct)
- `ElevenLabs.ASTSubtractionOperatorNodeOutput.TypeValue` (enum)
- `ElevenLabs.AgentBranchResponse` (struct)
- `ElevenLabs.AgentBranchResponse.ProtectionStatus` (enum)
- `ElevenLabs.AgentBranchSummary` (struct)
- `ElevenLabs.AgentBranchSummary.ProtectionStatus` (enum)
- `ElevenLabs.AgentConfigOverrideInput` (struct)
- `ElevenLabs.AgentConfigOverrideOutput` (struct)
- `ElevenLabs.AgentDeploymentRequest` (struct)
- `ElevenLabs.AgentPolicyOverrideInput` (struct)
- `ElevenLabs.AgentPolicyOverrideOutput` (struct)
- `ElevenLabs.AgentResponseClientEvent` (struct)
- `ElevenLabs.AgentResponseClientEvent.TypeValue` (enum)
- `ElevenLabs.AgentSummaryBatchSuccessfulResponseModel` (struct)
- `ElevenLabs.AgentSummaryBatchSuccessfulResponseModel.Status` (enum)
- `ElevenLabs.AgentWorkspaceOverridesInput` (struct)
- `ElevenLabs.AgentWorkspaceOverridesOutput` (struct)
- `ElevenLabs.AnyOfJsonSchemaPropertyInput` (struct)
- `ElevenLabs.AnyOfJsonSchemaPropertyOutput` (struct)
- `ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse` (struct)
- `ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.AuthType` (enum)
- `ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.Status` (enum)
- `ElevenLabs.ApiIntegrationOAuth2CustomAppResponse` (struct)
- `ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.AuthType` (enum)
- `ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.Status` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigInput` (struct)
- `ElevenLabs.ApiIntegrationWebhookToolConfigInput.ExecutionMode` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigInput.InterruptionMode` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigInput.PreToolSpeech` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSound` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolErrorHandlingMode` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigInput.TypeValue` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigOutput` (struct)
- `ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ExecutionMode` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigOutput.InterruptionMode` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigOutput.PreToolSpeech` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSound` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolErrorHandlingMode` (enum)
- `ElevenLabs.ApiIntegrationWebhookToolConfigOutput.TypeValue` (enum)
- `ElevenLabs.ArrayJsonSchemaPropertyInput` (struct)
- `ElevenLabs.ArrayJsonSchemaPropertyInput.Items` (enum)
- `ElevenLabs.ArrayJsonSchemaPropertyInput.PropertyKind` (enum)
- `ElevenLabs.ArrayJsonSchemaPropertyInput.TypeValue` (enum)
- `ElevenLabs.ArrayJsonSchemaPropertyOutput` (struct)
- `ElevenLabs.ArrayJsonSchemaPropertyOutput.Items` (enum)
- `ElevenLabs.ArrayJsonSchemaPropertyOutput.TypeValue` (enum)
- `ElevenLabs.AudioAnalysis` (struct)
- `ElevenLabs.AudioAnalysis.Status` (enum)
- `ElevenLabs.BasicAuthResponse` (struct)
- `ElevenLabs.BasicAuthResponse.AuthType` (enum)
- `ElevenLabs.BasicAuthResponse.Status` (enum)
- `ElevenLabs.BearerAuthResponse` (struct)
- `ElevenLabs.BearerAuthResponse.AuthType` (enum)
- `ElevenLabs.BearerAuthResponse.Status` (enum)
- `ElevenLabs.BulkOperationResponse` (struct)
- `ElevenLabs.BulkOperationResponse.Status` (enum)
- `ElevenLabs.BulkOperationsResponse` (struct)
- `ElevenLabs.BytedanceSeedance25Request` (struct)
- `ElevenLabs.BytedanceSeedance25Request.AspectRatio` (enum)
- `ElevenLabs.BytedanceSeedance25Request.ModelId` (enum)
- `ElevenLabs.BytedanceSeedance25Request.Resolution` (enum)
- `ElevenLabs.BytedanceSeedance2FastRequest` (struct)
- `ElevenLabs.BytedanceSeedance2FastRequest.AspectRatio` (enum)
- `ElevenLabs.BytedanceSeedance2FastRequest.ModelId` (enum)
- `ElevenLabs.BytedanceSeedance2FastRequest.Resolution` (enum)
- `ElevenLabs.BytedanceSeedance2MiniRequest` (struct)
- `ElevenLabs.BytedanceSeedance2MiniRequest.AspectRatio` (enum)
- `ElevenLabs.BytedanceSeedance2MiniRequest.ModelId` (enum)
- `ElevenLabs.BytedanceSeedance2MiniRequest.Resolution` (enum)
- `ElevenLabs.BytedanceSeedance2Request` (struct)
- `ElevenLabs.BytedanceSeedance2Request.AspectRatio` (enum)
- `ElevenLabs.BytedanceSeedance2Request.ModelId` (enum)
- `ElevenLabs.BytedanceSeedance2Request.Resolution` (enum)
- `ElevenLabs.BytedanceSeedream5LiteRequest` (struct)
- `ElevenLabs.BytedanceSeedream5LiteRequest.AspectRatio` (enum)
- `ElevenLabs.BytedanceSeedream5LiteRequest.ModelId` (enum)
- `ElevenLabs.BytedanceSeedream5LiteRequest.Resolution` (enum)
- `ElevenLabs.BytedanceSeedream5ProRequest` (struct)
- `ElevenLabs.BytedanceSeedream5ProRequest.AspectRatio` (enum)
- `ElevenLabs.BytedanceSeedream5ProRequest.ModelId` (enum)
- `ElevenLabs.BytedanceSeedream5ProRequest.Resolution` (enum)
- `ElevenLabs.CampaignCallsResponse` (struct)
- `ElevenLabs.CampaignLeadsResponse` (struct)
- `ElevenLabs.CampaignPolicySnapshot` (struct)
- `ElevenLabs.ChapterContentInputModel` (struct)
- `ElevenLabs.ChapterContentResponseModel` (struct)
- `ElevenLabs.ChapterResponseModel` (struct)
- `ElevenLabs.ChapterResponseModel.State` (enum)
- `ElevenLabs.ClientToolResultItem` (struct)
- `ElevenLabs.ClientToolResultItem.ErrorType` (enum)
- `ElevenLabs.ClientToolResultItem.TypeValue` (enum)
- `ElevenLabs.ContentGuardrailInput` (struct)
- `ElevenLabs.ContentGuardrailInput.ExecutionMode` (enum)
- `ElevenLabs.ContentGuardrailInput.TriggerAction` (enum)
- `ElevenLabs.ContentGuardrailOutput` (struct)
- `ElevenLabs.ContentGuardrailOutput.ExecutionMode` (enum)
- `ElevenLabs.ContentGuardrailOutput.TriggerAction` (enum)
- `ElevenLabs.ConvAIWorkspaceStoredSecretConfig` (struct)
- `ElevenLabs.ConvAIWorkspaceStoredSecretConfig.TypeValue` (enum)
- `ElevenLabs.ConversationConfigClientOverrideConfigInput` (struct)
- `ElevenLabs.ConversationConfigClientOverrideConfigOutput` (struct)
- `ElevenLabs.ConversationGroupsResponseModel` (struct)
- `ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelInput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelInput.Result` (enum)
- `ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelInput.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.Result` (enum)
- `ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelInput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelInput.ToolDetails` (enum)
- `ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelInput.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput.ToolDetails` (enum)
- `ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput.TypeValue` (enum)
- `ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2` (struct)
- `ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2.Provider` (enum)
- `ElevenLabs.CreateTicketMessageResponse` (struct)
- `ElevenLabs.CreatifyAurora2Request` (struct)
- `ElevenLabs.CreatifyAurora2Request.ModelId` (enum)
- `ElevenLabs.CreatifyAurora2Request.Resolution` (enum)
- `ElevenLabs.CreatifyAuroraRequest` (struct)
- `ElevenLabs.CreatifyAuroraRequest.ModelId` (enum)
- `ElevenLabs.CreatifyAuroraRequest.Resolution` (enum)
- `ElevenLabs.CustomGuardrailsConfigInput` (struct)
- `ElevenLabs.CustomGuardrailsConfigOutput` (struct)
- `ElevenLabs.CustomHeaderAuthResponse` (struct)
- `ElevenLabs.CustomHeaderAuthResponse.AuthType` (enum)
- `ElevenLabs.CustomHeaderAuthResponse.Status` (enum)
- `ElevenLabs.DataCollectionResultCommonModel` (struct)
- `ElevenLabs.DefaultSharingGroupResponseModel` (struct)
- `ElevenLabs.DefaultSharingGroupResponseModel.PermissionLevel` (enum)
- `ElevenLabs.DubbingLanguageListResponse` (struct)
- `ElevenLabs.DubbingMetadataPageResponseModel` (struct)
- `ElevenLabs.DubbingProjectListResponse` (struct)
- `ElevenLabs.DubbingTranscriptUtterance` (struct)
- `ElevenLabs.ElevenFlashV25Request` (struct)
- `ElevenLabs.ElevenFlashV25Request.ModelId` (enum)
- `ElevenLabs.ElevenFlashV25Request.OutputFormat` (enum)
- `ElevenLabs.ElevenMultilingualV2Request` (struct)
- `ElevenLabs.ElevenMultilingualV2Request.ModelId` (enum)
- `ElevenLabs.ElevenMultilingualV2Request.OutputFormat` (enum)
- `ElevenLabs.ElevenV3Request` (struct)
- `ElevenLabs.ElevenV3Request.ModelId` (enum)
- `ElevenLabs.ElevenV3Request.OutputFormat` (enum)
- `ElevenLabs.EnvironmentVariablesListResponse` (struct)
- `ElevenLabs.ExotelTransferInput` (struct)
- `ElevenLabs.ExotelTransferInput.Config` (enum)
- `ElevenLabs.ExotelTransferInput.TypeValue` (enum)
- `ElevenLabs.ExotelTransferOutput` (struct)
- `ElevenLabs.ExotelTransferOutput.Config` (enum)
- `ElevenLabs.ExotelTransferOutput.TypeValue` (enum)
- `ElevenLabs.ExportUserMemoryResponseModel` (struct)
- `ElevenLabs.ExtendedSubscriptionResponseModel` (struct)
- `ElevenLabs.ExtendedSubscriptionResponseModel.BillingPeriod` (enum)
- `ElevenLabs.ExtendedSubscriptionResponseModel.CharacterRefreshPeriod` (enum)
- `ElevenLabs.ExtendedSubscriptionResponseModel.Currency` (enum)
- `ElevenLabs.ExtendedSubscriptionResponseModel.MaxCreditLimitExtension` (enum)
- `ElevenLabs.ExtendedSubscriptionResponseModel.PendingChange` (enum)
- `ElevenLabs.ExtendedSubscriptionResponseModel.Status` (enum)
- `ElevenLabs.FeaturesUsageCommonModel` (struct)
- `ElevenLabs.FineTuningResponseModel` (struct)
- `ElevenLabs.FineTuningResponseModel.State` (enum)
- `ElevenLabs.GPTImage15Request` (struct)
- `ElevenLabs.GPTImage15Request.AspectRatio` (enum)
- `ElevenLabs.GPTImage15Request.Background` (enum)
- `ElevenLabs.GPTImage15Request.ModelId` (enum)
- `ElevenLabs.GPTImage15Request.Quality` (enum)
- `ElevenLabs.GPTImage1Request` (struct)
- `ElevenLabs.GPTImage1Request.AspectRatio` (enum)
- `ElevenLabs.GPTImage1Request.Background` (enum)
- `ElevenLabs.GPTImage1Request.ModelId` (enum)
- `ElevenLabs.GPTImage1Request.Quality` (enum)
- `ElevenLabs.GPTImage25FlareRequest` (struct)
- `ElevenLabs.GPTImage25FlareRequest.AspectRatio` (enum)
- `ElevenLabs.GPTImage25FlareRequest.Background` (enum)
- `ElevenLabs.GPTImage25FlareRequest.ModelId` (enum)
- `ElevenLabs.GPTImage25FlareRequest.Quality` (enum)
- `ElevenLabs.GPTImage25FlareRequest.Resolution` (enum)
- `ElevenLabs.GPTImage25SunburstRequest` (struct)
- `ElevenLabs.GPTImage25SunburstRequest.AspectRatio` (enum)
- `ElevenLabs.GPTImage25SunburstRequest.Background` (enum)
- `ElevenLabs.GPTImage25SunburstRequest.ModelId` (enum)
- `ElevenLabs.GPTImage25SunburstRequest.Quality` (enum)
- `ElevenLabs.GPTImage25SunburstRequest.Resolution` (enum)
- `ElevenLabs.GPTImage26FlareRequest` (struct)
- `ElevenLabs.GPTImage26FlareRequest.AspectRatio` (enum)
- `ElevenLabs.GPTImage26FlareRequest.Background` (enum)
- `ElevenLabs.GPTImage26FlareRequest.ModelId` (enum)
- `ElevenLabs.GPTImage26FlareRequest.Quality` (enum)
- `ElevenLabs.GPTImage26FlareRequest.Resolution` (enum)
- `ElevenLabs.GPTImage26SunburstRequest` (struct)
- `ElevenLabs.GPTImage26SunburstRequest.AspectRatio` (enum)
- `ElevenLabs.GPTImage26SunburstRequest.Background` (enum)
- `ElevenLabs.GPTImage26SunburstRequest.ModelId` (enum)
- `ElevenLabs.GPTImage26SunburstRequest.Quality` (enum)
- `ElevenLabs.GPTImage26SunburstRequest.Resolution` (enum)
- `ElevenLabs.GPTImage2Request` (struct)
- `ElevenLabs.GPTImage2Request.AspectRatio` (enum)
- `ElevenLabs.GPTImage2Request.ModelId` (enum)
- `ElevenLabs.GPTImage2Request.Quality` (enum)
- `ElevenLabs.GPTImage2Request.Resolution` (enum)
- `ElevenLabs.Gemini25FlashImageRequest` (struct)
- `ElevenLabs.Gemini25FlashImageRequest.AspectRatio` (enum)
- `ElevenLabs.Gemini25FlashImageRequest.ModelId` (enum)
- `ElevenLabs.Gemini31FlashImageRequest` (struct)
- `ElevenLabs.Gemini31FlashImageRequest.AspectRatio` (enum)
- `ElevenLabs.Gemini31FlashImageRequest.ModelId` (enum)
- `ElevenLabs.Gemini31FlashImageRequest.Resolution` (enum)
- `ElevenLabs.Gemini31FlashLiteImageRequest` (struct)
- `ElevenLabs.Gemini31FlashLiteImageRequest.AspectRatio` (enum)
- `ElevenLabs.Gemini31FlashLiteImageRequest.ModelId` (enum)
- `ElevenLabs.Gemini31FlashLiteImageRequest.Resolution` (enum)
- `ElevenLabs.Gemini3ProImageRequest` (struct)
- `ElevenLabs.Gemini3ProImageRequest.AspectRatio` (enum)
- `ElevenLabs.Gemini3ProImageRequest.ModelId` (enum)
- `ElevenLabs.Gemini3ProImageRequest.Resolution` (enum)
- `ElevenLabs.GenerationChunkInput` (struct)
- `ElevenLabs.GenerationChunkInput.ConditionStrength` (enum)
- `ElevenLabs.GenerationChunkInput.ContextAdherence` (enum)
- `ElevenLabs.GenerationSourceContext` (struct)
- `ElevenLabs.GenerationSourceContext.SourceType` (enum)
- `ElevenLabs.GetAgentIssuesPageResponseModel` (struct)
- `ElevenLabs.GetAgentsPageResponseModel` (struct)
- `ElevenLabs.GetConvAISettingsResponseModel` (struct)
- `ElevenLabs.GetConvAISettingsResponseModel.DefaultLivekitStack` (enum)
- `ElevenLabs.GetConversationUsersPageResponseModel` (struct)
- `ElevenLabs.GetConversationsPageResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseListResponseModel` (struct)
- `ElevenLabs.GetKnowledgeBaseListResponseModel.Documents` (enum)
- `ElevenLabs.GetLibraryVoicesResponseModel` (struct)
- `ElevenLabs.GetPhoneNumbersPageResponseModel` (struct)
- `ElevenLabs.GetPhoneNumbersPageResponseModel.PhoneNumbers` (enum)
- `ElevenLabs.GetTestInvocationsPageResponseModel` (struct)
- `ElevenLabs.GetTestsPageResponseModel` (struct)
- `ElevenLabs.GetTestsSummariesByIdsResponseModel` (struct)
- `ElevenLabs.GetTicketResponse` (struct)
- `ElevenLabs.GetTicketResponse.Assignee` (enum)
- `ElevenLabs.GetTicketResponse.Events` (enum)
- `ElevenLabs.GetTicketResponse.Priority` (enum)
- `ElevenLabs.GetTicketResponse.SecondaryAssignee` (enum)
- `ElevenLabs.GetTicketResponse.Status` (enum)
- `ElevenLabs.ImageAnalysis` (struct)
- `ElevenLabs.ImageAnalysis.Status` (enum)
- `ElevenLabs.KnowledgeBaseContentSearchResult` (struct)
- `ElevenLabs.KnowledgeBaseContentSearchResult.Document` (enum)
- `ElevenLabs.KnowledgeBaseSummaryBatchSuccessfulResponseModel` (struct)
- `ElevenLabs.KnowledgeBaseSummaryBatchSuccessfulResponseModel.Data` (enum)
- `ElevenLabs.KnowledgeBaseSummaryBatchSuccessfulResponseModel.Status` (enum)
- `ElevenLabs.LLMInfoModel` (struct)
- `ElevenLabs.LLMInfoModel.AvailableReasoningEfforts` (enum)
- `ElevenLabs.LLMInfoModel.AvailableServiceTiers` (enum)
- `ElevenLabs.LLMInfoModel.Llm` (enum)
- `ElevenLabs.LLMUsageInput` (struct)
- `ElevenLabs.LLMUsageOutput` (struct)
- `ElevenLabs.ListMCPToolsResponseModel` (struct)
- `ElevenLabs.ListResponseAgentDeploymentHistoryItem` (struct)
- `ElevenLabs.ListSpeechEnginesResponse` (struct)
- `ElevenLabs.MTLSAuthResponse` (struct)
- `ElevenLabs.MTLSAuthResponse.AuthType` (enum)
- `ElevenLabs.MTLSAuthResponse.Status` (enum)
- `ElevenLabs.MediaGenerationListResponse` (struct)
- `ElevenLabs.MessagesSearchResponse` (struct)
- `ElevenLabs.ModerationGuardrailInput` (struct)
- `ElevenLabs.ModerationGuardrailInput.ExecutionMode` (enum)
- `ElevenLabs.ModerationGuardrailOutput` (struct)
- `ElevenLabs.ModerationGuardrailOutput.ExecutionMode` (enum)
- `ElevenLabs.OAuth2ClientCredsResponse` (struct)
- `ElevenLabs.OAuth2ClientCredsResponse.AuthType` (enum)
- `ElevenLabs.OAuth2ClientCredsResponse.Status` (enum)
- `ElevenLabs.ObjectJsonSchemaPropertyInput` (struct)
- `ElevenLabs.ObjectJsonSchemaPropertyInput.AdditionalProperties` (enum)
- `ElevenLabs.ObjectJsonSchemaPropertyInput.Properties` (enum)
- `ElevenLabs.ObjectJsonSchemaPropertyInput.PropertyKind` (enum)
- `ElevenLabs.ObjectJsonSchemaPropertyInput.TypeValue` (enum)
- `ElevenLabs.ObjectJsonSchemaPropertyOutput` (struct)
- `ElevenLabs.ObjectJsonSchemaPropertyOutput.AdditionalProperties` (enum)
- `ElevenLabs.ObjectJsonSchemaPropertyOutput.Properties` (enum)
- `ElevenLabs.ObjectJsonSchemaPropertyOutput.TypeValue` (enum)
- `ElevenLabs.TicketCreatedEventResponse` (struct)
- `ElevenLabs.TicketCreatedEventResponse.Author` (enum)
- `ElevenLabs.TicketCreatedEventResponse.Priority` (enum)
- `ElevenLabs.TicketCreatedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketCreatedEventResponse.Visibility` (enum)
- `ElevenLabs.TicketDeadlineChangedEventResponse` (struct)
- `ElevenLabs.TicketDeadlineChangedEventResponse.Author` (enum)
- `ElevenLabs.TicketDeadlineChangedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketDeadlineChangedEventResponse.Visibility` (enum)
- `ElevenLabs.TicketDeletedEventResponse` (struct)
- `ElevenLabs.TicketDeletedEventResponse.Author` (enum)
- `ElevenLabs.TicketDeletedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketDeletedEventResponse.Visibility` (enum)
- `ElevenLabs.TicketListItemResponse` (struct)
- `ElevenLabs.TicketListItemResponse.Assignee` (enum)
- `ElevenLabs.TicketListItemResponse.Priority` (enum)
- `ElevenLabs.TicketListItemResponse.SecondaryAssignee` (enum)
- `ElevenLabs.TicketListItemResponse.Status` (enum)
- `ElevenLabs.TicketMessageEventResponse` (struct)
- `ElevenLabs.TicketMessageEventResponse.Author` (enum)
- `ElevenLabs.TicketMessageEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketMessageEventResponse.Visibility` (enum)
- `ElevenLabs.TicketPriorityChangedEventResponse` (struct)
- `ElevenLabs.TicketPriorityChangedEventResponse.After` (enum)
- `ElevenLabs.TicketPriorityChangedEventResponse.Author` (enum)
- `ElevenLabs.TicketPriorityChangedEventResponse.Before` (enum)
- `ElevenLabs.TicketPriorityChangedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketPriorityChangedEventResponse.Visibility` (enum)
- `ElevenLabs.TicketSLAPolicyResponse` (struct)
- `ElevenLabs.TicketSecondaryAssigneeChangedEventResponse` (struct)
- `ElevenLabs.TicketSecondaryAssigneeChangedEventResponse.After` (enum)
- `ElevenLabs.TicketSecondaryAssigneeChangedEventResponse.Author` (enum)
- `ElevenLabs.TicketSecondaryAssigneeChangedEventResponse.Before` (enum)
- `ElevenLabs.TicketSecondaryAssigneeChangedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketSecondaryAssigneeChangedEventResponse.Visibility` (enum)
- `ElevenLabs.TicketStatusChangedEventResponse` (struct)
- `ElevenLabs.TicketStatusChangedEventResponse.After` (enum)
- `ElevenLabs.TicketStatusChangedEventResponse.Author` (enum)
- `ElevenLabs.TicketStatusChangedEventResponse.Before` (enum)
- `ElevenLabs.TicketStatusChangedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketStatusChangedEventResponse.Visibility` (enum)
- `ElevenLabs.TicketSubjectChangedEventResponse` (struct)
- `ElevenLabs.TicketSubjectChangedEventResponse.Author` (enum)
- `ElevenLabs.TicketSubjectChangedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketSubjectChangedEventResponse.Visibility` (enum)
- `ElevenLabs.TicketSubscribersChangedEventResponse` (struct)
- `ElevenLabs.TicketSubscribersChangedEventResponse.Author` (enum)
- `ElevenLabs.TicketSubscribersChangedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketSubscribersChangedEventResponse.Visibility` (enum)
- `ElevenLabs.TicketTagIdsChangedEventResponse` (struct)
- `ElevenLabs.TicketTagIdsChangedEventResponse.Author` (enum)
- `ElevenLabs.TicketTagIdsChangedEventResponse.TypeValue` (enum)
- `ElevenLabs.TicketTagIdsChangedEventResponse.Visibility` (enum)
- `ElevenLabs.Tool` (struct)
- `ElevenLabs.TopicSentimentAggregate` (struct)
- `ElevenLabs.TransferToAgentToolConfigInput` (struct)
- `ElevenLabs.TransferToAgentToolConfigInput.SystemToolType` (enum)
- `ElevenLabs.TransferToAgentToolConfigOutput` (struct)
- `ElevenLabs.TransferToAgentToolConfigOutput.SystemToolType` (enum)
- `ElevenLabs.TransferToAgentToolResultSuccessModelInput` (struct)
- `ElevenLabs.TransferToAgentToolResultSuccessModelInput.BranchInfo` (enum)
- `ElevenLabs.TransferToAgentToolResultSuccessModelInput.ResultType` (enum)
- `ElevenLabs.TransferToAgentToolResultSuccessModelInput.Status` (enum)
- `ElevenLabs.TransferToAgentToolResultSuccessModelOutput` (struct)
- `ElevenLabs.TransferToAgentToolResultSuccessModelOutput.BranchInfo` (enum)
- `ElevenLabs.TransferToAgentToolResultSuccessModelOutput.ResultType` (enum)
- `ElevenLabs.TransferToAgentToolResultSuccessModelOutput.Status` (enum)
- `ElevenLabs.TriggeredGuardrailCommonModel` (struct)
- `ElevenLabs.TriggeredGuardrailCommonModel.ExecutionMode` (enum)
- `ElevenLabs.TriggeredGuardrailCommonModel.GuardrailDetails` (enum)
- `ElevenLabs.TriggeredGuardrailCommonModel.GuardrailType` (enum)
- `ElevenLabs.TurnConfig` (struct)
- `ElevenLabs.TurnConfig.Mode` (enum)
- `ElevenLabs.TurnConfig.SpellingPatience` (enum)
- `ElevenLabs.TurnConfig.TurnEagerness` (enum)
- `ElevenLabs.TurnConfig.TurnModel` (enum)
- `ElevenLabs.TurnConfigOverride` (struct)
- `ElevenLabs.TurnConfigOverrideConfig` (struct)
- `ElevenLabs.TurnConfigWorkflowOverride` (struct)
- `ElevenLabs.TurnConfigWorkflowOverride.Mode` (enum)
- `ElevenLabs.TurnConfigWorkflowOverride.SpellingPatience` (enum)
- `ElevenLabs.TurnConfigWorkflowOverride.TurnEagerness` (enum)
- `ElevenLabs.TurnConfigWorkflowOverride.TurnModel` (enum)
- `ElevenLabs.TwilioColdBlindTransferConfigInput` (struct)
- `ElevenLabs.TwilioColdBlindTransferConfigInput.PostDialDigits` (enum)
- `ElevenLabs.TwilioColdBlindTransferConfigInput.TransferDestination` (enum)
- `ElevenLabs.TwilioColdBlindTransferConfigInput.TypeValue` (enum)
- `ElevenLabs.TwilioColdBlindTransferConfigOutput` (struct)
- `ElevenLabs.TwilioColdBlindTransferConfigOutput.PostDialDigits` (enum)
- `ElevenLabs.TwilioColdBlindTransferConfigOutput.TransferDestination` (enum)
- `ElevenLabs.TwilioColdBlindTransferConfigOutput.TypeValue` (enum)
- `ElevenLabs.TwilioMachineDetectionConfig` (struct)
- `ElevenLabs.TwilioMachineDetectionConfig.Mode` (enum)
- `ElevenLabs.TwilioWarmConferenceTransferConfigInput` (struct)
- `ElevenLabs.TwilioWarmConferenceTransferConfigInput.PostDialDigits` (enum)
- `ElevenLabs.TwilioWarmConferenceTransferConfigInput.TransferDestination` (enum)
- `ElevenLabs.TwilioWarmConferenceTransferConfigInput.TypeValue` (enum)
- `ElevenLabs.TwilioWarmConferenceTransferConfigOutput` (struct)
- `ElevenLabs.TwilioWarmConferenceTransferConfigOutput.PostDialDigits` (enum)
- `ElevenLabs.TwilioWarmConferenceTransferConfigOutput.TransferDestination` (enum)
- `ElevenLabs.TwilioWarmConferenceTransferConfigOutput.TypeValue` (enum)
- `ElevenLabs.UnitTestSummaryResponseModel` (struct)
- `ElevenLabs.UnitTestSummaryResponseModel.ConversationInitiationSource` (enum)
- `ElevenLabs.UnitTestSummaryResponseModel.EntityType` (enum)
- `ElevenLabs.UnitTestSummaryResponseModel.TypeValue` (enum)
- `ElevenLabs.UnitTestToolCallParameter` (struct)
- `ElevenLabs.UnitTestToolCallParameter.Eval` (enum)
- `ElevenLabs.UpdateDocumentChunkingOverrideResponseModel` (struct)
- `ElevenLabs.UpsertOrderItemResponse` (struct)
- `ElevenLabs.UserEvaluationAnalysisItem` (struct)
- `ElevenLabs.UserEvaluationAnalysisItem.Kind` (enum)
- `ElevenLabs.UserEvaluationAnalysisItem.Llm` (enum)
- `ElevenLabs.UserEvaluationAnalysisItem.Scoring` (enum)
- `ElevenLabs.UserEvaluationAnalysisItem.Source` (enum)
- `ElevenLabs.VerificationAttemptResponseModel` (struct)
- `ElevenLabs.VideoAnalysisResult` (struct)
- `ElevenLabs.VideoReference` (enum)
- `ElevenLabs.VoicePreviewsResponseModel` (struct)
- `ElevenLabs.VoiceSharingResponseModel` (struct)
- `ElevenLabs.VoiceSharingResponseModel.Category` (enum)
- `ElevenLabs.VoiceSharingResponseModel.ReviewStatus` (enum)
- `ElevenLabs.VoiceSharingResponseModel.Status` (enum)
- `ElevenLabs.WatermarkCheck` (struct)
- `ElevenLabs.WebhookTarget` (enum)
- `ElevenLabs.WhatsAppConversationInfo` (struct)
- `ElevenLabs.WhatsAppConversationInfo.CallResult` (enum)
- `ElevenLabs.WhatsAppConversationInfo.Direction` (enum)
- `ElevenLabs.WhatsAppTemplateBodyComponentParams` (struct)
- `ElevenLabs.WhatsAppTemplateBodyComponentParams.TypeValue` (enum)
- `ElevenLabs.WhatsAppTemplateButtonComponentParams` (struct)
- `ElevenLabs.WhatsAppTemplateButtonComponentParams.TypeValue` (enum)
- `ElevenLabs.WhatsAppTemplateComponent` (struct)
- `ElevenLabs.WhatsAppTemplateDocumentParam` (struct)
- `ElevenLabs.WhatsAppTemplateDocumentParam.TypeValue` (enum)
- `ElevenLabs.WhatsAppTemplateImageParam` (struct)
- `ElevenLabs.WhatsAppTemplateImageParam.TypeValue` (enum)
- `ElevenLabs.WhatsAppTemplateLocationParam` (struct)
- `ElevenLabs.WhatsAppTemplateLocationParam.TypeValue` (enum)
- `ElevenLabs.WidgetLanguagePreset` (struct)
- `ElevenLabs.WidgetLanguagePresetResponse` (struct)
- `ElevenLabs.WorkflowEndNodeModelInput` (struct)
- `ElevenLabs.WorkflowEndNodeModelInput.Outcome` (enum)
- `ElevenLabs.WorkflowEndNodeModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowEndNodeModelOutput` (struct)
- `ElevenLabs.WorkflowEndNodeModelOutput.Outcome` (enum)
- `ElevenLabs.WorkflowEndNodeModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowFeaturesUsageCommonModel` (struct)
- `ElevenLabs.WorkflowStandaloneAgentNodeModelInput` (struct)
- `ElevenLabs.WorkflowStandaloneAgentNodeModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowStandaloneAgentNodeModelOutput` (struct)
- `ElevenLabs.WorkflowStandaloneAgentNodeModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowStartNodeModelInput` (struct)
- `ElevenLabs.WorkflowStartNodeModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowStartNodeModelOutput` (struct)
- `ElevenLabs.WorkflowStartNodeModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowStartProcedureNodeModelInput` (struct)
- `ElevenLabs.WorkflowStartProcedureNodeModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowStartProcedureNodeModelOutput` (struct)
- `ElevenLabs.WorkflowStartProcedureNodeModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowToolLocator` (struct)
- `ElevenLabs.WorkflowToolLocator.SchemaOverrides` (enum)
- `ElevenLabs.WorkingHours` (struct)
- `ElevenLabs.WorkspaceGroupResponseModel` (struct)
- `ElevenLabs.WorkspaceGroupResponseModel.GroupConcurrencyLimit` (enum)
- `ElevenLabs.WorkspaceGroupResponseModel.GroupDubbingConcurrencyLimit` (enum)
- `ElevenLabs.WorkspaceGroupResponseModel.GroupMusicConcurrencyLimit` (enum)
- `ElevenLabs.WorkspaceGroupResponseModel.GroupPvcLimit` (enum)
- `ElevenLabs.WorkspaceGroupResponseModel.GroupUsageLimit` (enum)
- `ElevenLabs.WorkspaceGroupResponseModel.Permissions` (enum)
- `ElevenLabs.WorkspaceNow` (struct)
- `ElevenLabs.WorkspaceWebhookResponseModel` (struct)
- `ElevenLabs.WorkspaceWebhookResponseModel.AuthType` (enum)
- `ElevenLabs.WorkspaceWebhookResponseModel.Events` (enum)

### ElevenLabs_Types_5

- `ElevenLabs.AddChapterResponseModel` (struct)
- `ElevenLabs.AddProjectResponseModel` (struct)
- `ElevenLabs.AgentTopicResponseModel` (struct)
- `ElevenLabs.AnalysisItemResponseModel` (struct)
- `ElevenLabs.AnalysisItemResponseModel.Definition` (enum)
- `ElevenLabs.AnalysisItemVersionResponseModel` (struct)
- `ElevenLabs.AnalysisItemVersionResponseModel.Definition` (enum)
- `ElevenLabs.AnalysisItemVersionsResponseModel` (struct)
- `ElevenLabs.AnalysisItemsResponseModel` (struct)
- `ElevenLabs.BatchCallResponse` (struct)
- `ElevenLabs.BatchCallResponse.PhoneProvider` (enum)
- `ElevenLabs.BatchCallResponse.Status` (enum)
- `ElevenLabs.CampaignConfigInput` (struct)
- `ElevenLabs.CampaignConfigOutput` (struct)
- `ElevenLabs.ChapterWithContentResponseModel` (struct)
- `ElevenLabs.ChapterWithContentResponseModel.State` (enum)
- `ElevenLabs.ClientSecretResponse` (struct)
- `ElevenLabs.ClientToolConfigInput` (struct)
- `ElevenLabs.ClientToolConfigInput.ExecutionMode` (enum)
- `ElevenLabs.ClientToolConfigInput.InterruptionMode` (enum)
- `ElevenLabs.ClientToolConfigInput.PreToolSpeech` (enum)
- `ElevenLabs.ClientToolConfigInput.ToolCallSound` (enum)
- `ElevenLabs.ClientToolConfigInput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.ClientToolConfigInput.ToolErrorHandlingMode` (enum)
- `ElevenLabs.ClientToolConfigInput.TypeValue` (enum)
- `ElevenLabs.ClientToolConfigOutput` (struct)
- `ElevenLabs.ClientToolConfigOutput.ExecutionMode` (enum)
- `ElevenLabs.ClientToolConfigOutput.InterruptionMode` (enum)
- `ElevenLabs.ClientToolConfigOutput.PreToolSpeech` (enum)
- `ElevenLabs.ClientToolConfigOutput.ToolCallSound` (enum)
- `ElevenLabs.ClientToolConfigOutput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.ClientToolConfigOutput.ToolErrorHandlingMode` (enum)
- `ElevenLabs.ClientToolConfigOutput.TypeValue` (enum)
- `ElevenLabs.CompositionPlan` (struct)
- `ElevenLabs.CompositionPlan.Chunks` (enum)
- `ElevenLabs.ConversationChargingCommonModel` (struct)
- `ElevenLabs.ConversationConfigClientOverrideInput` (struct)
- `ElevenLabs.ConversationConfigClientOverrideOutput` (struct)
- `ElevenLabs.ConversationHistoryAnalysisCommonModel` (struct)
- `ElevenLabs.ConversationHistoryAnalysisCommonModel.CallSuccessful` (enum)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelInput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelInput.PlatformEvent` (enum)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelInput.Role` (enum)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelInput.SourceMedium` (enum)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelInput.ToolResults` (enum)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelOutput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelOutput.PlatformEvent` (enum)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelOutput.Role` (enum)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelOutput.SourceMedium` (enum)
- `ElevenLabs.ConversationHistoryTranscriptCommonModelOutput.ToolResults` (enum)
- `ElevenLabs.ConversationHistoryTranscriptResponseModel` (struct)
- `ElevenLabs.ConversationHistoryTranscriptResponseModel.PlatformEvent` (enum)
- `ElevenLabs.ConversationHistoryTranscriptResponseModel.Role` (enum)
- `ElevenLabs.ConversationHistoryTranscriptResponseModel.SourceMedium` (enum)
- `ElevenLabs.ConversationHistoryTranscriptResponseModel.ToolResults` (enum)
- `ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput.TypeValue` (enum)
- `ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelOutput` (struct)
- `ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelOutput.TypeValue` (enum)
- `ElevenLabs.ConversationInitiationClientDataConfigInput` (struct)
- `ElevenLabs.ConversationInitiationClientDataConfigOutput` (struct)
- `ElevenLabs.ConversationInitiationClientDataInternal` (struct)
- `ElevenLabs.ConversationInitiationClientDataRequestInput` (struct)
- `ElevenLabs.ConversationInitiationClientDataRequestOutput` (struct)
- `ElevenLabs.CreateClientSecretRequest` (struct)
- `ElevenLabs.CreateProcedureRequestModel` (struct)
- `ElevenLabs.CreateProcedureRequestModel.TypeValue` (enum)
- `ElevenLabs.CustomGuardrailInput` (struct)
- `ElevenLabs.CustomGuardrailOutput` (struct)
- `ElevenLabs.DubbingResource` (struct)
- `ElevenLabs.DubbingTranscript` (struct)
- `ElevenLabs.DubbingTranscriptResponseModel` (struct)
- `ElevenLabs.DubbingTranscriptsResponseModel` (struct)
- `ElevenLabs.DubbingTranscriptsResponseModel.TranscriptFormat` (enum)
- `ElevenLabs.EditChapterResponseModel` (struct)
- `ElevenLabs.EditProjectResponseModel` (struct)
- `ElevenLabs.GetAgentEmbedResponseModel` (struct)
- `ElevenLabs.GetAgentTopicsResponseModel` (struct)
- `ElevenLabs.GetChaptersResponseModel` (struct)
- `ElevenLabs.GetProjectsResponseModel` (struct)
- `ElevenLabs.GetSpeechHistoryResponseModel` (struct)
- `ElevenLabs.GetToolExecutionsPageResponseModel` (struct)
- `ElevenLabs.GetWorkspaceSecretsResponseModel` (struct)
- `ElevenLabs.GuardrailsV1Input` (struct)
- `ElevenLabs.GuardrailsV1Input.Version` (enum)
- `ElevenLabs.GuardrailsV1Output` (struct)
- `ElevenLabs.GuardrailsV1Output.Version` (enum)
- `ElevenLabs.ImageGenerationRequest` (enum)
- `ElevenLabs.KnowledgeBaseContentSearchResponseModel` (struct)
- `ElevenLabs.LLMCategoryUsage` (struct)
- `ElevenLabs.LLMListResponseModel` (struct)
- `ElevenLabs.LanguagePresetInput` (struct)
- `ElevenLabs.LanguagePresetOutput` (struct)
- `ElevenLabs.LanguagesResponse` (enum)
- `ElevenLabs.ListAuthConnectionsResponse` (struct)
- `ElevenLabs.ListAuthConnectionsResponse.AuthConnections` (enum)
- `ElevenLabs.ListResponseAgentBranchSummary` (struct)
- `ElevenLabs.MCPServerConfigInput` (struct)
- `ElevenLabs.MCPServerConfigInput.ApprovalPolicy` (enum)
- `ElevenLabs.MCPServerConfigInput.AuthConnection` (enum)
- `ElevenLabs.MCPServerConfigInput.ExecutionMode` (enum)
- `ElevenLabs.MCPServerConfigInput.InterruptionMode` (enum)
- `ElevenLabs.MCPServerConfigInput.PreToolSpeech` (enum)
- `ElevenLabs.MCPServerConfigInput.RequestHeaders` (enum)
- `ElevenLabs.MCPServerConfigInput.RequestMeta` (enum)
- `ElevenLabs.MCPServerConfigInput.SecretToken` (enum)
- `ElevenLabs.MCPServerConfigInput.ToolCallSound` (enum)
- `ElevenLabs.MCPServerConfigInput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.MCPServerConfigInput.Transport` (enum)
- `ElevenLabs.MCPServerConfigInput.Url` (enum)
- `ElevenLabs.MCPServerConfigOutput` (struct)
- `ElevenLabs.MCPServerConfigOutput.ApprovalPolicy` (enum)
- `ElevenLabs.MCPServerConfigOutput.AuthConnection` (enum)
- `ElevenLabs.MCPServerConfigOutput.ExecutionMode` (enum)
- `ElevenLabs.MCPServerConfigOutput.InterruptionMode` (enum)
- `ElevenLabs.MCPServerConfigOutput.PreToolSpeech` (enum)
- `ElevenLabs.MCPServerConfigOutput.RequestHeaders` (enum)
- `ElevenLabs.MCPServerConfigOutput.RequestMeta` (enum)
- `ElevenLabs.MCPServerConfigOutput.SecretToken` (enum)
- `ElevenLabs.MCPServerConfigOutput.ToolCallSound` (enum)
- `ElevenLabs.MCPServerConfigOutput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.MCPServerConfigOutput.Transport` (enum)
- `ElevenLabs.MCPServerConfigOutput.Url` (enum)
- `ElevenLabs.MCPToolConfigOutput` (struct)
- `ElevenLabs.MCPToolConfigOutput.ApprovalPolicy` (enum)
- `ElevenLabs.MCPToolConfigOutput.ExecutionMode` (enum)
- `ElevenLabs.MCPToolConfigOutput.InputOverrides` (enum)
- `ElevenLabs.MCPToolConfigOutput.IntegrationType` (enum)
- `ElevenLabs.MCPToolConfigOutput.InterruptionMode` (enum)
- `ElevenLabs.MCPToolConfigOutput.PreToolSpeech` (enum)
- `ElevenLabs.MCPToolConfigOutput.ToolCallSound` (enum)
- `ElevenLabs.MCPToolConfigOutput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.MCPToolConfigOutput.ToolErrorHandlingMode` (enum)
- `ElevenLabs.MCPToolConfigOutput.TypeValue` (enum)
- `ElevenLabs.MCPToolConfigOverrideInput` (struct)
- `ElevenLabs.MCPToolConfigOverrideInput.ExecutionMode` (enum)
- `ElevenLabs.MCPToolConfigOverrideInput.InputOverrides` (enum)
- `ElevenLabs.MCPToolConfigOverrideInput.InterruptionMode` (enum)
- `ElevenLabs.MCPToolConfigOverrideInput.PreToolSpeech` (enum)
- `ElevenLabs.MCPToolConfigOverrideInput.ToolCallSound` (enum)
- `ElevenLabs.MCPToolConfigOverrideInput.ToolCallSound.Choice` (enum)
- `ElevenLabs.MCPToolConfigOverrideInput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.MCPToolConfigOverrideOutput` (struct)
- `ElevenLabs.MCPToolConfigOverrideOutput.ExecutionMode` (enum)
- `ElevenLabs.MCPToolConfigOverrideOutput.InputOverrides` (enum)
- `ElevenLabs.MCPToolConfigOverrideOutput.InterruptionMode` (enum)
- `ElevenLabs.MCPToolConfigOverrideOutput.PreToolSpeech` (enum)
- `ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound` (enum)
- `ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound.Choice` (enum)
- `ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.MultichannelSpeechToTextResponseModel` (struct)
- `ElevenLabs.MusicPrompt` (struct)
- `ElevenLabs.MusicUploadResponse` (struct)
- `ElevenLabs.MusicUploadResponse.CompositionPlan` (enum)
- `ElevenLabs.OAuth2JWTResponse` (struct)
- `ElevenLabs.OAuth2JWTResponse.Algorithm` (enum)
- `ElevenLabs.OAuth2JWTResponse.AuthType` (enum)
- `ElevenLabs.OAuth2JWTResponse.JwtUsage` (enum)
- `ElevenLabs.OAuth2JWTResponse.Status` (enum)
- `ElevenLabs.OAuth2JWTResponse.TokenResponseField` (enum)
- `ElevenLabs.OAuth2PasswordGrantResponse` (struct)
- `ElevenLabs.OAuth2PasswordGrantResponse.AuthType` (enum)
- `ElevenLabs.OAuth2PasswordGrantResponse.Status` (enum)
- `ElevenLabs.OpenAIAudioConfigInput` (struct)
- `ElevenLabs.OpenAIAudioConfigOutput` (struct)
- `ElevenLabs.OpenAISessionConfigInput` (struct)
- `ElevenLabs.OpenAISessionConfigInput.MaxResponseOutputTokens` (enum)
- `ElevenLabs.OpenAISessionConfigInput.Model` (enum)
- `ElevenLabs.OpenAISessionConfigInput.ToolChoice` (enum)
- `ElevenLabs.OpenAISessionConfigInput.Tools` (enum)
- `ElevenLabs.OpenAISessionConfigInput.Tracing` (enum)
- `ElevenLabs.OpenAISessionConfigInput.Truncation` (enum)
- `ElevenLabs.OpenAISessionConfigInput.TurnDetection` (enum)
- `ElevenLabs.OpenAISessionConfigInput.TypeValue` (enum)
- `ElevenLabs.OpenAISessionConfigOutput` (struct)
- `ElevenLabs.OpenAISessionConfigOutput.MaxResponseOutputTokens` (enum)
- `ElevenLabs.OpenAISessionConfigOutput.Model` (enum)
- `ElevenLabs.OpenAISessionConfigOutput.ToolChoice` (enum)
- `ElevenLabs.OpenAISessionConfigOutput.Tools` (enum)
- `ElevenLabs.OpenAISessionConfigOutput.Tracing` (enum)
- `ElevenLabs.OpenAISessionConfigOutput.TypeValue` (enum)
- `ElevenLabs.OrderItemInfo` (struct)
- `ElevenLabs.OrderItemRequestInput` (enum)
- `ElevenLabs.OrderItemRequestOutput` (enum)
- `ElevenLabs.OrderResponse` (struct)
- `ElevenLabs.OrderResponse.State` (enum)
- `ElevenLabs.PaginatedResultAgentMergeProposalResponse` (struct)
- `ElevenLabs.PaginatedResultTicketListItemResponse` (struct)
- `ElevenLabs.PaginatedResultTicketSLAPolicyResponse` (struct)
- `ElevenLabs.PairedLanguagesResponse` (struct)
- `ElevenLabs.PairedLanguagesResponse.Kind` (enum)
- `ElevenLabs.PhoneChannelConfigInput` (struct)
- `ElevenLabs.PhoneChannelConfigInput.Channel` (enum)
- `ElevenLabs.PhoneChannelConfigOutput` (struct)
- `ElevenLabs.PhoneChannelConfigOutput.Channel` (enum)
- `ElevenLabs.PhoneVoiceConfigInput` (struct)
- `ElevenLabs.PhoneVoiceConfigInput.Mode` (enum)
- `ElevenLabs.PhoneVoiceConfigOutput` (struct)
- `ElevenLabs.PhoneVoiceConfigOutput.Mode` (enum)
- `ElevenLabs.PodcastProjectResponseModel` (struct)
- `ElevenLabs.PolicyConfigInput` (struct)
- `ElevenLabs.PolicyConfigOutput` (struct)
- `ElevenLabs.PrivacyConfigInput` (struct)
- `ElevenLabs.PrivacyConfigOutput` (struct)
- `ElevenLabs.PrivateKeyJWTResponse` (struct)
- `ElevenLabs.PrivateKeyJWTResponse.Algorithm` (enum)
- `ElevenLabs.PrivateKeyJWTResponse.AuthType` (enum)
- `ElevenLabs.PrivateKeyJWTResponse.Status` (enum)
- `ElevenLabs.ProcedureAtVersionResponseModel` (struct)
- `ElevenLabs.ProcedureAtVersionResponseModel.TypeValue` (enum)
- `ElevenLabs.ProcedureDraftResponseModel` (struct)
- `ElevenLabs.ProcedureDraftResponseModel.TypeValue` (enum)
- `ElevenLabs.ProcedureVisibilityInput` (struct)
- `ElevenLabs.ProcedureVisibilityOutput` (struct)
- `ElevenLabs.ProjectExternalAudioResponseModel` (struct)
- `ElevenLabs.ProjectExternalAudioResponseModel.SourceContext` (enum)
- `ElevenLabs.ProjectExternalAudioResponseModel.TypeValue` (enum)
- `ElevenLabs.ProjectImageResponseModel` (struct)
- `ElevenLabs.ProjectImageResponseModel.Source` (enum)
- `ElevenLabs.ProjectImageResponseModel.TypeValue` (enum)
- `ElevenLabs.ProjectResponseModel` (struct)
- `ElevenLabs.ProjectResponseModel.AccessLevel` (enum)
- `ElevenLabs.ProjectResponseModel.AspectRatio` (enum)
- `ElevenLabs.ProjectResponseModel.Fiction` (enum)
- `ElevenLabs.ProjectResponseModel.SourceType` (enum)
- `ElevenLabs.ProjectResponseModel.State` (enum)
- `ElevenLabs.ProjectResponseModel.TargetAudience` (enum)
- `ElevenLabs.ProjectVideoResponseModel` (struct)
- `ElevenLabs.ProjectVideoResponseModel.TypeValue` (enum)
- `ElevenLabs.QueryArrayJsonSchemaPropertyInput` (struct)
- `ElevenLabs.QueryArrayJsonSchemaPropertyInput.Items` (enum)
- `ElevenLabs.QueryArrayJsonSchemaPropertyInput.PropertyKind` (enum)
- `ElevenLabs.QueryArrayJsonSchemaPropertyInput.TypeValue` (enum)
- `ElevenLabs.QueryArrayJsonSchemaPropertyOutput` (struct)
- `ElevenLabs.QueryArrayJsonSchemaPropertyOutput.Items` (enum)
- `ElevenLabs.QueryArrayJsonSchemaPropertyOutput.TypeValue` (enum)
- `ElevenLabs.RAGDocumentIndexesResponseModel` (struct)
- `ElevenLabs.RAGIndexBatchSuccessfulResponseModel` (struct)
- `ElevenLabs.RAGIndexBatchSuccessfulResponseModel.Status` (enum)
- `ElevenLabs.ReceptionAgentInfoResponse` (struct)
- `ElevenLabs.ReceptionAgentInfoResponse.Currency` (enum)
- `ElevenLabs.ReceptionAgentInfoResponse.ToolCallSound` (enum)
- `ElevenLabs.ReceptionAssetResource` (struct)
- `ElevenLabs.ReceptionConversation` (struct)
- `ElevenLabs.ReceptionConversation.Channel` (enum)
- `ElevenLabs.ReceptionConversation.Direction` (enum)
- `ElevenLabs.ReceptionConversation.Status` (enum)
- `ElevenLabs.ReceptionConversationDetail` (struct)
- `ElevenLabs.ReceptionConversationDetail.Channel` (enum)
- `ElevenLabs.ReceptionConversationDetail.Direction` (enum)
- `ElevenLabs.ReceptionConversationDetail.Status` (enum)
- `ElevenLabs.ReceptionConversationsPage` (struct)
- `ElevenLabs.ReceptionCustomerFacingAgentResponse` (struct)
- `ElevenLabs.ReceptionCustomerFacingAgentResponse.DeactivationReason` (enum)
- `ElevenLabs.ReceptionLocationResponse` (struct)
- `ElevenLabs.ReceptionLocationResponse.DeactivationReason` (enum)
- `ElevenLabs.ReceptionResellerBillingPeriod` (struct)
- `ElevenLabs.ReceptionResellerBillingPeriod.BillingPeriod` (enum)
- `ElevenLabs.ReceptionResellerBillingPeriod.ClosedBy` (enum)
- `ElevenLabs.ReceptionResellerWorkspaceBillingPeriods` (struct)
- `ElevenLabs.ReceptionServiceUpdateResponse` (struct)
- `ElevenLabs.ReceptionStaffResource` (struct)
- `ElevenLabs.RefreshTokenAuthResponse` (struct)
- `ElevenLabs.RefreshTokenAuthResponse.AuthType` (enum)
- `ElevenLabs.RefreshTokenAuthResponse.Status` (enum)
- `ElevenLabs.ResellerTierResponse` (struct)
- `ElevenLabs.ResellerTierResponse.Currency` (enum)
- `ElevenLabs.ResellerUpcomingPaymentsResponse` (struct)
- `ElevenLabs.ResellerWelcomeCopy` (struct)
- `ElevenLabs.ResellerWelcomeCopy.Body` (enum)
- `ElevenLabs.ResellerWelcomeCopy.Closing` (enum)
- `ElevenLabs.ResellerWelcomeCopy.CtaLabel` (enum)
- `ElevenLabs.ResellerWelcomeCopy.Greeting` (enum)
- `ElevenLabs.ResellerWelcomeCopy.Heading` (enum)
- `ElevenLabs.ResellerWelcomeCopy.Intro` (enum)
- `ElevenLabs.ResellerWelcomeCopy.Subject` (enum)
- `ElevenLabs.ResellerWelcomeEmailResponse` (struct)
- `ElevenLabs.ResellerWelcomeEmailResponse.Language` (enum)
- `ElevenLabs.ResellerWorkspaceUsage` (struct)
- `ElevenLabs.ResellerWorkspacesResponse` (struct)
- `ElevenLabs.ResellerWorkspacesUsageResponse` (struct)
- `ElevenLabs.SIPTransferInput` (struct)
- `ElevenLabs.SIPTransferInput.Config` (enum)
- `ElevenLabs.SIPTransferInput.TypeValue` (enum)
- `ElevenLabs.SIPTransferOutput` (struct)
- `ElevenLabs.SIPTransferOutput.Config` (enum)
- `ElevenLabs.SIPTransferOutput.TypeValue` (enum)
- `ElevenLabs.SampleResponseModel` (struct)
- `ElevenLabs.ScopedAnalysisResult` (struct)
- `ElevenLabs.ScopedAnalysisResult.Scope` (enum)
- `ElevenLabs.ScopedAnalysisResult.Successful` (enum)
- `ElevenLabs.SlackBotAuthResponse` (struct)
- `ElevenLabs.SlackBotAuthResponse.AuthType` (enum)
- `ElevenLabs.SlackBotAuthResponse.Provider` (enum)
- `ElevenLabs.SlackBotAuthResponse.Status` (enum)
- `ElevenLabs.SongSection` (struct)
- `ElevenLabs.SpeakerSegment` (struct)
- `ElevenLabs.SpeakerSeparationResponseModel` (struct)
- `ElevenLabs.SpeakerSeparationResponseModel.Status` (enum)
- `ElevenLabs.SpeechHistoryItemResponseModel` (struct)
- `ElevenLabs.SpeechHistoryItemResponseModel.Source` (enum)
- `ElevenLabs.SpeechHistoryItemResponseModel.VoiceCategory` (enum)
- `ElevenLabs.SpeechToTextChunkResponseModel` (struct)
- `ElevenLabs.SpeechToTextChunkResponseModel.EditedTranscript` (enum)
- `ElevenLabs.StateUpdateInput` (struct)
- `ElevenLabs.StateUpdateInput.TypeValue` (enum)
- `ElevenLabs.StateUpdateOutput` (struct)
- `ElevenLabs.StateUpdateOutput.TypeValue` (enum)
- `ElevenLabs.StreamEndedEvent` (struct)
- `ElevenLabs.StreamEndedEvent.TypeValue` (enum)
- `ElevenLabs.StreamEnvelope` (struct)
- `ElevenLabs.StreamEnvelope.Event` (enum)
- `ElevenLabs.SubAgentInput` (struct)
- `ElevenLabs.SubAgentInput.ExecutionMode` (enum)
- `ElevenLabs.SubAgentOutput` (struct)
- `ElevenLabs.SubAgentOutput.ExecutionMode` (enum)
- `ElevenLabs.SubmitWhatsAppChannelConfig` (struct)
- `ElevenLabs.SubmitWhatsAppChannelConfig.Channel` (enum)
- `ElevenLabs.SubmitWhatsAppChannelConfig.ModeConfig` (enum)
- `ElevenLabs.TelephonyCallConfigInput` (struct)
- `ElevenLabs.TelephonyCallConfigOutput` (struct)
- `ElevenLabs.TemplatePort` (struct)
- `ElevenLabs.TemplateRunInput` (enum)
- `ElevenLabs.TemplateRunListResponse` (struct)
- `ElevenLabs.TemplateRunResponse` (struct)
- `ElevenLabs.TemplateRunResponse.Status` (enum)
- `ElevenLabs.TemplateVersion` (struct)
- `ElevenLabs.TextToSpeechGenerationRequest` (enum)
- `ElevenLabs.ToolExecutionResponseModel` (struct)
- `ElevenLabs.ToolExecutionResponseModel.ToolCallDetails` (enum)
- `ElevenLabs.ToolResponseMockConfigInput` (struct)
- `ElevenLabs.ToolResponseMockConfigOutput` (struct)
- `ElevenLabs.TopicMetricsAggregate` (struct)
- `ElevenLabs.TransferRuleInput` (struct)
- `ElevenLabs.TransferRuleInput.ProviderConfigs` (enum)
- `ElevenLabs.TransferRuleOutput` (struct)
- `ElevenLabs.TransferRuleOutput.ProviderConfigs` (enum)
- `ElevenLabs.TwilioTransferInput` (struct)
- `ElevenLabs.TwilioTransferInput.Config` (enum)
- `ElevenLabs.TwilioTransferInput.TypeValue` (enum)
- `ElevenLabs.TwilioTransferOutput` (struct)
- `ElevenLabs.TwilioTransferOutput.Config` (enum)
- `ElevenLabs.TwilioTransferOutput.TypeValue` (enum)
- `ElevenLabs.UnitTestToolCallEvaluationModelInput` (struct)
- `ElevenLabs.UnitTestToolCallEvaluationModelOutput` (struct)
- `ElevenLabs.UpdateAnalysisItemAttachmentsResponseModel` (struct)
- `ElevenLabs.UpdateAnalysisItemAttachmentsResponseModel.Results` (enum)
- `ElevenLabs.UpsertOrderItemRequest` (struct)
- `ElevenLabs.UrlSecretAuthResponse` (struct)
- `ElevenLabs.UrlSecretAuthResponse.AuthType` (enum)
- `ElevenLabs.UrlSecretAuthResponse.Status` (enum)
- `ElevenLabs.UserDataCollectionAnalysisItemInput` (struct)
- `ElevenLabs.UserDataCollectionAnalysisItemInput.Kind` (enum)
- `ElevenLabs.UserDataCollectionAnalysisItemInput.Llm` (enum)
- `ElevenLabs.UserDataCollectionAnalysisItemInput.Source` (enum)
- `ElevenLabs.UserDataCollectionAnalysisItemOutput` (struct)
- `ElevenLabs.UserDataCollectionAnalysisItemOutput.Kind` (enum)
- `ElevenLabs.UserDataCollectionAnalysisItemOutput.Llm` (enum)
- `ElevenLabs.UserDataCollectionAnalysisItemOutput.Source` (enum)
- `ElevenLabs.UserMemorySettingsInput` (struct)
- `ElevenLabs.UserMemorySettingsInput.Scale` (enum)
- `ElevenLabs.UserMemorySettingsOutput` (struct)
- `ElevenLabs.UserMemorySettingsOutput.Scale` (enum)
- `ElevenLabs.UserMessageInputItem` (struct)
- `ElevenLabs.UserMessageInputItem.Content` (enum)
- `ElevenLabs.UserMessageInputItem.TypeValue` (enum)
- `ElevenLabs.UserResponseModel` (struct)
- `ElevenLabs.UserResponseModel.SeatType` (enum)
- `ElevenLabs.Veo31FastRequest` (struct)
- `ElevenLabs.Veo31FastRequest.AspectRatio` (enum)
- `ElevenLabs.Veo31FastRequest.ModelId` (enum)
- `ElevenLabs.Veo31FastRequest.Resolution` (enum)
- `ElevenLabs.Veo31Request` (struct)
- `ElevenLabs.Veo31Request.AspectRatio` (enum)
- `ElevenLabs.Veo31Request.ModelId` (enum)
- `ElevenLabs.Veo31Request.Resolution` (enum)
- `ElevenLabs.VeoImageReference` (struct)
- `ElevenLabs.VeoImageReference.Role` (enum)
- `ElevenLabs.VideoAnalysis` (struct)
- `ElevenLabs.VideoAnalysis.Status` (enum)
- `ElevenLabs.VoiceVerificationResponseModel` (struct)
- `ElevenLabs.WhatsAppAuthResponse` (struct)
- `ElevenLabs.WhatsAppAuthResponse.AuthType` (enum)
- `ElevenLabs.WhatsAppAuthResponse.Provider` (enum)
- `ElevenLabs.WhatsAppAuthResponse.Status` (enum)
- `ElevenLabs.WhatsAppMessageConfig` (struct)
- `ElevenLabs.WhatsAppMessageConfig.Mode` (enum)
- `ElevenLabs.WhatsAppTemplate` (struct)
- `ElevenLabs.WhatsAppTemplate.ParameterFormat` (enum)
- `ElevenLabs.WhatsAppTemplateHeaderComponentParams` (struct)
- `ElevenLabs.WhatsAppTemplateHeaderComponentParams.Parameters` (enum)
- `ElevenLabs.WhatsAppTemplateHeaderComponentParams.TypeValue` (enum)
- `ElevenLabs.WidgetConfigInput` (struct)
- `ElevenLabs.WidgetConfigInput.Avatar` (enum)
- `ElevenLabs.WidgetConfigInput.Expandable` (enum)
- `ElevenLabs.WidgetConfigInput.FeedbackMode` (enum)
- `ElevenLabs.WidgetConfigInput.Layout` (enum)
- `ElevenLabs.WidgetConfigInput.Placement` (enum)
- `ElevenLabs.WidgetConfigInput.StartCollapsed` (enum)
- `ElevenLabs.WidgetConfigInput.SyntaxHighlightTheme` (enum)
- `ElevenLabs.WidgetConfigInput.Variant` (enum)
- `ElevenLabs.WidgetConfigOutput` (struct)
- `ElevenLabs.WidgetConfigOutput.Avatar` (enum)
- `ElevenLabs.WidgetConfigOutput.Expandable` (enum)
- `ElevenLabs.WidgetConfigOutput.FeedbackMode` (enum)
- `ElevenLabs.WidgetConfigOutput.Layout` (enum)
- `ElevenLabs.WidgetConfigOutput.Placement` (enum)
- `ElevenLabs.WidgetConfigOutput.StartCollapsed` (enum)
- `ElevenLabs.WidgetConfigOutput.SyntaxHighlightTheme` (enum)
- `ElevenLabs.WidgetConfigOutput.Variant` (enum)
- `ElevenLabs.WidgetConfigResponseModel` (struct)
- `ElevenLabs.WidgetConfigResponseModel.Avatar` (enum)
- `ElevenLabs.WidgetConfigResponseModel.Expandable` (enum)
- `ElevenLabs.WidgetConfigResponseModel.FeedbackMode` (enum)
- `ElevenLabs.WidgetConfigResponseModel.Layout` (enum)
- `ElevenLabs.WidgetConfigResponseModel.Placement` (enum)
- `ElevenLabs.WidgetConfigResponseModel.StartCollapsed` (enum)
- `ElevenLabs.WidgetConfigResponseModel.SyntaxHighlightTheme` (enum)
- `ElevenLabs.WidgetConfigResponseModel.Variant` (enum)
- `ElevenLabs.WorkflowExpressionConditionModelInput` (struct)
- `ElevenLabs.WorkflowExpressionConditionModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowExpressionConditionModelOutput` (struct)
- `ElevenLabs.WorkflowExpressionConditionModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelInput` (struct)
- `ElevenLabs.WorkflowPhoneNumberNodeModelInput.CustomSipHeaders` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelInput.PostDialDigits` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelInput.ProviderConfigs` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferDestination` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferType` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelOutput` (struct)
- `ElevenLabs.WorkflowPhoneNumberNodeModelOutput.CustomSipHeaders` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelOutput.PostDialDigits` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelOutput.ProviderConfigs` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferDestination` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferType` (enum)
- `ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowStateUpdateInput` (struct)
- `ElevenLabs.WorkflowStateUpdateInput.TypeValue` (enum)
- `ElevenLabs.WorkflowStateUpdateOutput` (struct)
- `ElevenLabs.WorkflowStateUpdateOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowToolNestedToolsStepModelInput` (struct)
- `ElevenLabs.WorkflowToolNestedToolsStepModelInput.Results` (enum)
- `ElevenLabs.WorkflowToolNestedToolsStepModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowToolNestedToolsStepModelOutput` (struct)
- `ElevenLabs.WorkflowToolNestedToolsStepModelOutput.Results` (enum)
- `ElevenLabs.WorkflowToolNestedToolsStepModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowToolNodeModelInput` (struct)
- `ElevenLabs.WorkflowToolNodeModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowToolNodeModelOutput` (struct)
- `ElevenLabs.WorkflowToolNodeModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowToolResponseModelInput` (struct)
- `ElevenLabs.WorkflowToolResponseModelInput.Steps` (enum)
- `ElevenLabs.WorkflowToolResponseModelOutput` (struct)
- `ElevenLabs.WorkflowToolResponseModelOutput.Steps` (enum)
- `ElevenLabs.WorkspaceApiKeyListResponseModel` (struct)
- `ElevenLabs.WorkspaceApiKeyResponseModel` (struct)
- `ElevenLabs.WorkspaceApiKeyResponseModel.DisableReason` (enum)
- `ElevenLabs.WorkspaceApiKeyResponseModel.Permissions` (enum)
- `ElevenLabs.WorkspaceAuditLogEntryResponse` (struct)
- `ElevenLabs.WorkspaceAuditLogEntryResponse.ActivityId` (enum)
- `ElevenLabs.WorkspaceAuditLogsPageResponse` (struct)
- `ElevenLabs.WorkspaceServiceAccountResponseModel` (struct)
- `ElevenLabs.WorkspaceWebhookListResponseModel` (struct)

### ElevenLabs_Types_6

- `ElevenLabs.AddLeadsResponse` (struct)
- `ElevenLabs.AdhocAgentConfigOverrideForTestRequestModel` (struct)
- `ElevenLabs.AgentConfigAPIModelInput` (struct)
- `ElevenLabs.AgentConfigAPIModelOutput` (struct)
- `ElevenLabs.AgentConfigAPIModelWorkflowOverrideInput` (struct)
- `ElevenLabs.AgentConfigAPIModelWorkflowOverrideOutput` (struct)
- `ElevenLabs.AgentPlatformSettingsRequestModel` (struct)
- `ElevenLabs.AgentPlatformSettingsRequestModel.AnalysisLlm` (enum)
- `ElevenLabs.AgentPlatformSettingsRequestModel.DataCollectionScopes` (enum)
- `ElevenLabs.AgentPlatformSettingsRequestModel.TrustContext` (enum)
- `ElevenLabs.AgentPlatformSettingsResponseModel` (struct)
- `ElevenLabs.AgentPlatformSettingsResponseModel.AnalysisLlm` (enum)
- `ElevenLabs.AgentPlatformSettingsResponseModel.DataCollectionScopes` (enum)
- `ElevenLabs.AgentPlatformSettingsResponseModel.TrustContext` (enum)
- `ElevenLabs.AgentSimulatedChatTestResponseModel` (struct)
- `ElevenLabs.AgentWorkflowRequestModel` (struct)
- `ElevenLabs.AgentWorkflowRequestModel.Nodes` (enum)
- `ElevenLabs.AgentWorkflowResponseModel` (struct)
- `ElevenLabs.AgentWorkflowResponseModel.Nodes` (enum)
- `ElevenLabs.BatchCallDetailedResponse` (struct)
- `ElevenLabs.BatchCallDetailedResponse.PhoneProvider` (enum)
- `ElevenLabs.BatchCallDetailedResponse.Status` (enum)
- `ElevenLabs.BuiltInToolsInput` (struct)
- `ElevenLabs.BuiltInToolsOutput` (struct)
- `ElevenLabs.BuiltInToolsWorkflowOverrideInput` (struct)
- `ElevenLabs.BuiltInToolsWorkflowOverrideOutput` (struct)
- `ElevenLabs.CampaignPageResponse` (struct)
- `ElevenLabs.CampaignResponse` (struct)
- `ElevenLabs.CampaignResponse.Channel` (enum)
- `ElevenLabs.CampaignResponse.ChannelConfig` (enum)
- `ElevenLabs.CampaignResponse.Mode` (enum)
- `ElevenLabs.CampaignResponse.Source` (enum)
- `ElevenLabs.CampaignResponse.Status` (enum)
- `ElevenLabs.CampaignResponse.Variant` (enum)
- `ElevenLabs.CompileProceduresResponseModel` (struct)
- `ElevenLabs.ConversationHistoryMetadataCommonModel` (struct)
- `ElevenLabs.ConversationHistoryMetadataCommonModel.AgentCreatedFrom` (enum)
- `ElevenLabs.ConversationHistoryMetadataCommonModel.AgentLastUpdatedFrom` (enum)
- `ElevenLabs.ConversationHistoryMetadataCommonModel.AuthorizationMethod` (enum)
- `ElevenLabs.ConversationHistoryMetadataCommonModel.ConversationInitiationSource` (enum)
- `ElevenLabs.ConversationHistoryMetadataCommonModel.PhoneCall` (enum)
- `ElevenLabs.ConversationSimulationSpecification` (struct)
- `ElevenLabs.ConversationalConfigAPIModelInput` (struct)
- `ElevenLabs.ConversationalConfigAPIModelOutput` (struct)
- `ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideInput` (struct)
- `ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideOutput` (struct)
- `ElevenLabs.CreateResponseUnitTestRequest` (struct)
- `ElevenLabs.CreateResponseUnitTestRequest.ConversationInitiationSource` (enum)
- `ElevenLabs.CreateResponseUnitTestRequest.TypeValue` (enum)
- `ElevenLabs.CreateSimulationTestRequest` (struct)
- `ElevenLabs.CreateSimulationTestRequest.ConversationInitiationSource` (enum)
- `ElevenLabs.CreateSimulationTestRequest.EvaluationModel` (enum)
- `ElevenLabs.CreateSimulationTestRequest.SimulatedUserModel` (enum)
- `ElevenLabs.CreateSimulationTestRequest.TypeValue` (enum)
- `ElevenLabs.CreateToolCallUnitTestRequest` (struct)
- `ElevenLabs.CreateToolCallUnitTestRequest.ConversationInitiationSource` (enum)
- `ElevenLabs.CreateToolCallUnitTestRequest.TypeValue` (enum)
- `ElevenLabs.GetAgentResponseModel` (struct)
- `ElevenLabs.GetAgentResponseModel.PhoneNumbers` (enum)
- `ElevenLabs.GetConversationResponseModel` (struct)
- `ElevenLabs.GetConversationResponseModel.Status` (enum)
- `ElevenLabs.GetResponseUnitTestResponseModel` (struct)
- `ElevenLabs.GetResponseUnitTestResponseModel.ConversationInitiationSource` (enum)
- `ElevenLabs.GetResponseUnitTestResponseModel.TypeValue` (enum)
- `ElevenLabs.GetSimulationTestResponseModel` (struct)
- `ElevenLabs.GetSimulationTestResponseModel.ConversationInitiationSource` (enum)
- `ElevenLabs.GetSimulationTestResponseModel.EvaluationModel` (enum)
- `ElevenLabs.GetSimulationTestResponseModel.SimulatedUserModel` (enum)
- `ElevenLabs.GetSimulationTestResponseModel.TypeValue` (enum)
- `ElevenLabs.GetTestSuiteInvocationResponseModel` (struct)
- `ElevenLabs.GetTestSuiteInvocationResponseModel.BucketingStatus` (enum)
- `ElevenLabs.GetToolCallUnitTestResponseModel` (struct)
- `ElevenLabs.GetToolCallUnitTestResponseModel.ConversationInitiationSource` (enum)
- `ElevenLabs.GetToolCallUnitTestResponseModel.TypeValue` (enum)
- `ElevenLabs.GetVoicesResponseModel` (struct)
- `ElevenLabs.GetVoicesV2ResponseModel` (struct)
- `ElevenLabs.ListProceduresResponseModel` (struct)
- `ElevenLabs.MCPServerResponseModel` (struct)
- `ElevenLabs.MCPServerResponseModel.DependentAgents` (enum)
- `ElevenLabs.MCPServersResponseModel` (struct)
- `ElevenLabs.OutboundCallRecipient` (struct)
- `ElevenLabs.OutboundCallRecipientResponseModel` (struct)
- `ElevenLabs.OutboundCallRecipientResponseModel.Status` (enum)
- `ElevenLabs.ProcedureListItemResponseModel` (struct)
- `ElevenLabs.ProcedureListItemResponseModel.TypeValue` (enum)
- `ElevenLabs.ProcedureRefResponseModel` (struct)
- `ElevenLabs.ProcedureRefResponseModel.TypeValue` (enum)
- `ElevenLabs.ProjectExtendedResponseModel` (struct)
- `ElevenLabs.ProjectExtendedResponseModel.AccessLevel` (enum)
- `ElevenLabs.ProjectExtendedResponseModel.ApplyTextNormalization` (enum)
- `ElevenLabs.ProjectExtendedResponseModel.AspectRatio` (enum)
- `ElevenLabs.ProjectExtendedResponseModel.Assets` (enum)
- `ElevenLabs.ProjectExtendedResponseModel.Fiction` (enum)
- `ElevenLabs.ProjectExtendedResponseModel.QualityPreset` (enum)
- `ElevenLabs.ProjectExtendedResponseModel.SourceType` (enum)
- `ElevenLabs.ProjectExtendedResponseModel.State` (enum)
- `ElevenLabs.ProjectExtendedResponseModel.TargetAudience` (enum)
- `ElevenLabs.PromptAgentAPIModelInput` (struct)
- `ElevenLabs.PromptAgentAPIModelInput.BackupLlmConfig` (enum)
- `ElevenLabs.PromptAgentAPIModelInput.Llm` (enum)
- `ElevenLabs.PromptAgentAPIModelInput.ReasoningEffort` (enum)
- `ElevenLabs.PromptAgentAPIModelInput.ServiceTier` (enum)
- `ElevenLabs.PromptAgentAPIModelInput.Tools` (enum)
- `ElevenLabs.PromptAgentAPIModelOutput` (struct)
- `ElevenLabs.PromptAgentAPIModelOutput.BackupLlmConfig` (enum)
- `ElevenLabs.PromptAgentAPIModelOutput.Llm` (enum)
- `ElevenLabs.PromptAgentAPIModelOutput.ReasoningEffort` (enum)
- `ElevenLabs.PromptAgentAPIModelOutput.ServiceTier` (enum)
- `ElevenLabs.PromptAgentAPIModelOutput.Tools` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideInput` (struct)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideInput.BackupLlmConfig` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideInput.Llm` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideInput.ReasoningEffort` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideInput.ServiceTier` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideInput.Tools` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideOutput` (struct)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideOutput.BackupLlmConfig` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideOutput.Llm` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideOutput.ReasoningEffort` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideOutput.ServiceTier` (enum)
- `ElevenLabs.PromptAgentAPIModelWorkflowOverrideOutput.Tools` (enum)
- `ElevenLabs.QueryParamsJsonSchemaInput` (struct)
- `ElevenLabs.QueryParamsJsonSchemaInput.Properties` (enum)
- `ElevenLabs.QueryParamsJsonSchemaOutput` (struct)
- `ElevenLabs.QueryParamsJsonSchemaOutput.Properties` (enum)
- `ElevenLabs.ReceptionResellerWorkspacesBillingPeriodsResponse` (struct)
- `ElevenLabs.ResponseUnitTestModel` (struct)
- `ElevenLabs.ResponseUnitTestModel.ConversationInitiationSource` (enum)
- `ElevenLabs.ResponseUnitTestModel.TypeValue` (enum)
- `ElevenLabs.SimulationTestModel` (struct)
- `ElevenLabs.SimulationTestModel.ConversationInitiationSource` (enum)
- `ElevenLabs.SimulationTestModel.EvaluationModel` (enum)
- `ElevenLabs.SimulationTestModel.SimulatedUserModel` (enum)
- `ElevenLabs.SimulationTestModel.TypeValue` (enum)
- `ElevenLabs.SpeechEngineResponse` (struct)
- `ElevenLabs.SubagentConfigInput` (struct)
- `ElevenLabs.SubagentConfigInput.PreToolSpeech` (enum)
- `ElevenLabs.SubagentConfigOutput` (struct)
- `ElevenLabs.SubagentConfigOutput.PreToolSpeech` (enum)
- `ElevenLabs.SubmitCampaignRecipient` (struct)
- `ElevenLabs.SubmitCampaignResponse` (struct)
- `ElevenLabs.SystemToolConfigInput` (struct)
- `ElevenLabs.SystemToolConfigInput.InterruptionMode` (enum)
- `ElevenLabs.SystemToolConfigInput.Params` (enum)
- `ElevenLabs.SystemToolConfigInput.PreToolSpeech` (enum)
- `ElevenLabs.SystemToolConfigInput.ToolCallSound` (enum)
- `ElevenLabs.SystemToolConfigInput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.SystemToolConfigInput.ToolErrorHandlingMode` (enum)
- `ElevenLabs.SystemToolConfigInput.TypeValue` (enum)
- `ElevenLabs.SystemToolConfigOutput` (struct)
- `ElevenLabs.SystemToolConfigOutput.InterruptionMode` (enum)
- `ElevenLabs.SystemToolConfigOutput.Params` (enum)
- `ElevenLabs.SystemToolConfigOutput.PreToolSpeech` (enum)
- `ElevenLabs.SystemToolConfigOutput.ToolCallSound` (enum)
- `ElevenLabs.SystemToolConfigOutput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.SystemToolConfigOutput.ToolErrorHandlingMode` (enum)
- `ElevenLabs.SystemToolConfigOutput.TypeValue` (enum)
- `ElevenLabs.TemplateListResponse` (struct)
- `ElevenLabs.TemplateSummary` (struct)
- `ElevenLabs.TestFromConversationMetadataInput` (struct)
- `ElevenLabs.TestFromConversationMetadataOutput` (struct)
- `ElevenLabs.ToolCallUnitTestModel` (struct)
- `ElevenLabs.ToolCallUnitTestModel.ConversationInitiationSource` (enum)
- `ElevenLabs.ToolCallUnitTestModel.TypeValue` (enum)
- `ElevenLabs.ToolResponseModel` (struct)
- `ElevenLabs.ToolResponseModel.ToolConfig` (enum)
- `ElevenLabs.ToolsResponseModel` (struct)
- `ElevenLabs.TransferToNumberToolConfigInput` (struct)
- `ElevenLabs.TransferToNumberToolConfigInput.SystemToolType` (enum)
- `ElevenLabs.TransferToNumberToolConfigOutput` (struct)
- `ElevenLabs.TransferToNumberToolConfigOutput.SystemToolType` (enum)
- `ElevenLabs.UnitTestRunResponseModel` (struct)
- `ElevenLabs.UnitTestRunResponseModel.Status` (enum)
- `ElevenLabs.UnitTestRunResponseModel.TestInfo` (enum)
- `ElevenLabs.UpdateResponseUnitTestRequest` (struct)
- `ElevenLabs.UpdateResponseUnitTestRequest.ConversationInitiationSource` (enum)
- `ElevenLabs.UpdateResponseUnitTestRequest.TypeValue` (enum)
- `ElevenLabs.UpdateSimulationTestRequest` (struct)
- `ElevenLabs.UpdateSimulationTestRequest.ConversationInitiationSource` (enum)
- `ElevenLabs.UpdateSimulationTestRequest.EvaluationModel` (enum)
- `ElevenLabs.UpdateSimulationTestRequest.SimulatedUserModel` (enum)
- `ElevenLabs.UpdateSimulationTestRequest.TypeValue` (enum)
- `ElevenLabs.UpdateStateToolConfigInput` (struct)
- `ElevenLabs.UpdateStateToolConfigInput.SystemToolType` (enum)
- `ElevenLabs.UpdateStateToolConfigOutput` (struct)
- `ElevenLabs.UpdateStateToolConfigOutput.SystemToolType` (enum)
- `ElevenLabs.UpdateToolCallUnitTestRequest` (struct)
- `ElevenLabs.UpdateToolCallUnitTestRequest.ConversationInitiationSource` (enum)
- `ElevenLabs.UpdateToolCallUnitTestRequest.TypeValue` (enum)
- `ElevenLabs.VideoGenerationRequest` (enum)
- `ElevenLabs.VoiceResponseModel` (struct)
- `ElevenLabs.VoiceResponseModel.Category` (enum)
- `ElevenLabs.VoiceResponseModel.LabellingStatus` (enum)
- `ElevenLabs.VoiceResponseModel.RecordingQuality` (enum)
- `ElevenLabs.VoiceResponseModel.SafetyControl` (enum)
- `ElevenLabs.WebhookToolApiSchemaConfigInput` (struct)
- `ElevenLabs.WebhookToolApiSchemaConfigInput.AuthConnection` (enum)
- `ElevenLabs.WebhookToolApiSchemaConfigInput.ContentType` (enum)
- `ElevenLabs.WebhookToolApiSchemaConfigInput.Method` (enum)
- `ElevenLabs.WebhookToolApiSchemaConfigInput.RequestHeaders` (enum)
- `ElevenLabs.WebhookToolApiSchemaConfigOutput` (struct)
- `ElevenLabs.WebhookToolApiSchemaConfigOutput.AuthConnection` (enum)
- `ElevenLabs.WebhookToolApiSchemaConfigOutput.ContentType` (enum)
- `ElevenLabs.WebhookToolApiSchemaConfigOutput.Method` (enum)
- `ElevenLabs.WebhookToolApiSchemaConfigOutput.RequestHeaders` (enum)
- `ElevenLabs.WebhookToolConfigInput` (struct)
- `ElevenLabs.WebhookToolConfigInput.ExecutionMode` (enum)
- `ElevenLabs.WebhookToolConfigInput.InterruptionMode` (enum)
- `ElevenLabs.WebhookToolConfigInput.PreToolSpeech` (enum)
- `ElevenLabs.WebhookToolConfigInput.ToolCallSound` (enum)
- `ElevenLabs.WebhookToolConfigInput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.WebhookToolConfigInput.ToolErrorHandlingMode` (enum)
- `ElevenLabs.WebhookToolConfigInput.TypeValue` (enum)
- `ElevenLabs.WebhookToolConfigOutput` (struct)
- `ElevenLabs.WebhookToolConfigOutput.ExecutionMode` (enum)
- `ElevenLabs.WebhookToolConfigOutput.InterruptionMode` (enum)
- `ElevenLabs.WebhookToolConfigOutput.PreToolSpeech` (enum)
- `ElevenLabs.WebhookToolConfigOutput.ToolCallSound` (enum)
- `ElevenLabs.WebhookToolConfigOutput.ToolCallSoundBehavior` (enum)
- `ElevenLabs.WebhookToolConfigOutput.ToolErrorHandlingMode` (enum)
- `ElevenLabs.WebhookToolConfigOutput.TypeValue` (enum)
- `ElevenLabs.WhatsAppChannelConfig` (struct)
- `ElevenLabs.WhatsAppChannelConfig.Channel` (enum)
- `ElevenLabs.WhatsAppChannelConfig.ModeConfig` (enum)
- `ElevenLabs.WorkflowEdgeModelInput` (struct)
- `ElevenLabs.WorkflowEdgeModelInput.BackwardCondition` (enum)
- `ElevenLabs.WorkflowEdgeModelInput.ForwardCondition` (enum)
- `ElevenLabs.WorkflowEdgeModelOutput` (struct)
- `ElevenLabs.WorkflowEdgeModelOutput.BackwardCondition` (enum)
- `ElevenLabs.WorkflowEdgeModelOutput.ForwardCondition` (enum)
- `ElevenLabs.WorkflowOverrideAgentNodeModelInput` (struct)
- `ElevenLabs.WorkflowOverrideAgentNodeModelInput.EntryBehavior` (enum)
- `ElevenLabs.WorkflowOverrideAgentNodeModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowOverrideAgentNodeModelOutput` (struct)
- `ElevenLabs.WorkflowOverrideAgentNodeModelOutput.EntryBehavior` (enum)
- `ElevenLabs.WorkflowOverrideAgentNodeModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowSayNodeModelInput` (struct)
- `ElevenLabs.WorkflowSayNodeModelInput.Message` (enum)
- `ElevenLabs.WorkflowSayNodeModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowSayNodeModelOutput` (struct)
- `ElevenLabs.WorkflowSayNodeModelOutput.Message` (enum)
- `ElevenLabs.WorkflowSayNodeModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkflowUpdateStateNodeModelInput` (struct)
- `ElevenLabs.WorkflowUpdateStateNodeModelInput.TypeValue` (enum)
- `ElevenLabs.WorkflowUpdateStateNodeModelOutput` (struct)
- `ElevenLabs.WorkflowUpdateStateNodeModelOutput.TypeValue` (enum)
- `ElevenLabs.WorkspaceBatchCallsResponse` (struct)
- `ElevenLabs.WorkspaceConfigResponse` (struct)
- `ElevenLabs.WorkspaceServiceAccountListResponseModel` (struct)

## Operations

### `ElevenLabsContracts.API.V2.Voices`

- `list(_:)`: `GET /v2/voices`

### `ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase.Size`

- `get(agentId:)`: `GET /v1/convai/agent/{agentId}/knowledge-base/size`

### `ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate`

- `create(agentId:_:)`: `POST /v1/convai/agent/{agentId}/llm-usage/calculate`

### `ElevenLabsContracts1.V1.Convai.AgentTesting`

- `get(testId:)`: `GET /v1/convai/agent-testing/{testId}`
- `replace(testId:_:)`: `PUT /v1/convai/agent-testing/{testId}`
- `delete(testId:)`: `DELETE /v1/convai/agent-testing/{testId}`
- `list(_:)`: `GET /v1/convai/agent-testing`

### `ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove`

- `create(_:)`: `POST /v1/convai/agent-testing/bulk-move`

### `ElevenLabsContracts1.V1.Convai.AgentTesting.Create`

- `create(_:)`: `POST /v1/convai/agent-testing/create`

### `ElevenLabsContracts1.V1.Convai.AgentTesting.Folders`

- `create(_:)`: `POST /v1/convai/agent-testing/folders`
- `get(folderId:)`: `GET /v1/convai/agent-testing/folders/{folderId}`
- `update(folderId:_:)`: `PATCH /v1/convai/agent-testing/folders/{folderId}`
- `delete(folderId:_:)`: `DELETE /v1/convai/agent-testing/folders/{folderId}`

### `ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries`

- `create(_:)`: `POST /v1/convai/agent-testing/summaries`

### `ElevenLabsContracts1.V1.Convai.Agents`

- `get(agentId:_:)`: `GET /v1/convai/agents/{agentId}`
- `update(agentId:_:_:)`: `PATCH /v1/convai/agents/{agentId}`
- `delete(agentId:_:)`: `DELETE /v1/convai/agents/{agentId}`
- `avatar(agentId:_:)`: `POST /v1/convai/agents/{agentId}/avatar`
- `list(_:)`: `GET /v1/convai/agents`
- `duplicate(agentId:_:)`: `POST /v1/convai/agents/{agentId}/duplicate`
- `runTests(agentId:_:)`: `POST /v1/convai/agents/{agentId}/run-tests`

### `ElevenLabsContracts1.V1.Convai.Agents.Branches`

- `list(agentId:_:)`: `GET /v1/convai/agents/{agentId}/branches`
- `create(agentId:_:)`: `POST /v1/convai/agents/{agentId}/branches`
- `get(agentId:branchId:)`: `GET /v1/convai/agents/{agentId}/branches/{branchId}`
- `update(agentId:branchId:_:)`: `PATCH /v1/convai/agents/{agentId}/branches/{branchId}`
- `merge(agentId:sourceBranchId:_:_:)`: `POST /v1/convai/agents/{agentId}/branches/{sourceBranchId}/merge`
- `rebase(agentId:branchId:_:_:)`: `POST /v1/convai/agents/{agentId}/branches/{branchId}/rebase`
- `revert(agentId:branchId:_:)`: `POST /v1/convai/agents/{agentId}/branches/{branchId}/revert`

### `ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview`

- `get(agentId:sourceBranchId:_:)`: `GET /v1/convai/agents/{agentId}/branches/{sourceBranchId}/merge-preview`

### `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures`

- `list(agentId:branchId:_:)`: `GET /v1/convai/agents/{agentId}/branches/{branchId}/procedures`
- `create(agentId:branchId:_:)`: `POST /v1/convai/agents/{agentId}/branches/{branchId}/procedures`
- `get(agentId:branchId:procedureId:_:)`: `GET /v1/convai/agents/{agentId}/branches/{branchId}/procedures/{procedureId}`
- `delete(agentId:branchId:procedureId:)`: `DELETE /v1/convai/agents/{agentId}/branches/{branchId}/procedures/{procedureId}`

### `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Compile`

- `create(agentId:branchId:)`: `POST /v1/convai/agents/{agentId}/branches/{branchId}/procedures/compile`

### `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft`

- `get(agentId:branchId:procedureId:)`: `GET /v1/convai/agents/{agentId}/branches/{branchId}/procedures/{procedureId}/draft`
- `update(agentId:branchId:procedureId:_:)`: `PATCH /v1/convai/agents/{agentId}/branches/{branchId}/procedures/{procedureId}/draft`
- `delete(agentId:branchId:procedureId:)`: `DELETE /v1/convai/agents/{agentId}/branches/{branchId}/procedures/{procedureId}/draft`

### `ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility`

- `update(agentId:branchId:procedureId:_:)`: `PATCH /v1/convai/agents/{agentId}/branches/{branchId}/procedures/{procedureId}/visibility`

### `ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview`

- `get(agentId:branchId:_:)`: `GET /v1/convai/agents/{agentId}/branches/{branchId}/rebase-preview`

### `ElevenLabsContracts1.V1.Convai.Agents.Create`

- `create(_:_:)`: `POST /v1/convai/agents/create`

### `ElevenLabsContracts1.V1.Convai.Agents.Deployments`

- `list(agentId:_:)`: `GET /v1/convai/agents/{agentId}/deployments`
- `create(agentId:_:)`: `POST /v1/convai/agents/{agentId}/deployments`

### `ElevenLabsContracts1.V1.Convai.Agents.Drafts`

- `create(agentId:_:_:)`: `POST /v1/convai/agents/{agentId}/drafts`
- `delete(agentId:_:)`: `DELETE /v1/convai/agents/{agentId}/drafts`

### `ElevenLabsContracts1.V1.Convai.Agents.HoldAudio`

- `create(agentId:_:)`: `POST /v1/convai/agents/{agentId}/hold-audio`
- `delete(agentId:)`: `DELETE /v1/convai/agents/{agentId}/hold-audio`

### `ElevenLabsContracts1.V1.Convai.Agents.Issues`

- `list(agentId:_:)`: `GET /v1/convai/agents/{agentId}/issues`
- `create(agentId:_:)`: `POST /v1/convai/agents/{agentId}/issues`

### `ElevenLabsContracts1.V1.Convai.Agents.Issues.AssignableUsers`

- `list(agentId:)`: `GET /v1/convai/agents/{agentId}/issues/assignable-users`

### `ElevenLabsContracts1.V1.Convai.Agents.Link`

- `get(agentId:)`: `GET /v1/convai/agents/{agentId}/link`

### `ElevenLabsContracts1.V1.Convai.Agents.MergeProposals`

- `list(agentId:_:)`: `GET /v1/convai/agents/{agentId}/merge-proposals`
- `create(agentId:_:)`: `POST /v1/convai/agents/{agentId}/merge-proposals`
- `get(agentId:mergeProposalId:)`: `GET /v1/convai/agents/{agentId}/merge-proposals/{mergeProposalId}`
- `update(agentId:mergeProposalId:_:)`: `PATCH /v1/convai/agents/{agentId}/merge-proposals/{mergeProposalId}`
- `reviews(agentId:mergeProposalId:_:)`: `POST /v1/convai/agents/{agentId}/merge-proposals/{mergeProposalId}/reviews`
- `comments(agentId:mergeProposalId:_:)`: `POST /v1/convai/agents/{agentId}/merge-proposals/{mergeProposalId}/comments`
- `merge(agentId:mergeProposalId:_:)`: `POST /v1/convai/agents/{agentId}/merge-proposals/{mergeProposalId}/merge`

### `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation`

- `callAsFunction(agentId:_:)`: `POST /v1/convai/agents/{agentId}/simulate-conversation`

### `ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream`

- `create(agentId:_:)`: `POST /v1/convai/agents/{agentId}/simulate-conversation/stream`

### `ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents`

- `get(agentId:_:)`: `GET /v1/convai/agents/{agentId}/subagent-dependents`

### `ElevenLabsContracts1.V1.Convai.Agents.Summaries`

- `get(_:)`: `GET /v1/convai/agents/summaries`

### `ElevenLabsContracts1.V1.Convai.Agents.Topics`

- `list(agentId:_:)`: `GET /v1/convai/agents/{agentId}/topics`

### `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets`

- `list(agentId:_:)`: `GET /v1/convai/agents/{agentId}/triage-tickets`
- `create(agentId:_:)`: `POST /v1/convai/agents/{agentId}/triage-tickets`

### `ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.AssignableUsers`

- `list(agentId:)`: `GET /v1/convai/agents/{agentId}/triage-tickets/assignable-users`

### `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Entities`

- `delete(agentId:entityId:)`: `DELETE /v1/convai/agents/{agentId}/user-memory/entities/{entityId}`

### `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase`

- `create(agentId:_:)`: `POST /v1/convai/agents/{agentId}/user-memory/erase`

### `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export`

- `create(agentId:_:)`: `POST /v1/convai/agents/{agentId}/user-memory/export`

### `ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Facts`

- `delete(agentId:factId:)`: `DELETE /v1/convai/agents/{agentId}/user-memory/facts/{factId}`

### `ElevenLabsContracts1.V1.Convai.Agents.Versions`

- `get(agentId:versionId:)`: `GET /v1/convai/agents/{agentId}/versions/{versionId}`

### `ElevenLabsContracts1.V1.Convai.Agents.Widget`

- `get(agentId:_:)`: `GET /v1/convai/agents/{agentId}/widget`

### `ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl`

- `get(_:)`: `GET /v1/convai/conversation/get-signed-url`

### `ElevenLabsContracts1.V1.Convai.Conversation.Token`

- `get(_:)`: `GET /v1/convai/conversation/token`

### `ElevenLabsContracts1.V1.Convai.Conversations`

- `list(_:)`: `GET /v1/convai/conversations`
- `create(_:)`: `POST /v1/convai/conversations`
- `get(conversationId:_:)`: `GET /v1/convai/conversations/{conversationId}`
- `delete(conversationId:)`: `DELETE /v1/convai/conversations/{conversationId}`
- `feedback(conversationId:_:)`: `POST /v1/convai/conversations/{conversationId}/feedback`
- `stop(conversationId:_:)`: `POST /v1/convai/conversations/{conversationId}/stop`

### `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run`

- `create(conversationId:_:)`: `POST /v1/convai/conversations/{conversationId}/analysis/evaluations/run`

### `ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Run`

- `create(conversationId:)`: `POST /v1/convai/conversations/{conversationId}/analysis/run`

### `ElevenLabsContracts1.V1.Convai.Conversations.Audio`

- `get(conversationId:)`: `GET /v1/convai/conversations/{conversationId}/audio`

### `ElevenLabsContracts1.V1.Convai.Conversations.Files`

- `get(conversationId:fileId:)`: `GET /v1/convai/conversations/{conversationId}/files/{fileId}`
- `delete(conversationId:fileId:)`: `DELETE /v1/convai/conversations/{conversationId}/files/{fileId}`
- `create(conversationId:_:)`: `POST /v1/convai/conversations/{conversationId}/files`

### `ElevenLabsContracts1.V1.Convai.Conversations.Messages`

- `callAsFunction(conversationId:_:)`: `POST /v1/convai/conversations/{conversationId}/messages`

### `ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch`

- `list(_:)`: `GET /v1/convai/conversations/messages/smart-search`

### `ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream`

- `create(conversationId:_:)`: `POST /v1/convai/conversations/{conversationId}/messages/stream`

### `ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch`

- `list(_:)`: `GET /v1/convai/conversations/messages/text-search`

### `ElevenLabsContracts1.V1.Convai.Conversations.Resolve`

- `get(_:)`: `GET /v1/convai/conversations/resolve`

### `ElevenLabsContracts1.V1.Convai.Conversations.SipMessages`

- `list(conversationId:_:)`: `GET /v1/convai/conversations/{conversationId}/sip-messages`

### `ElevenLabsContracts1.V1.Convai.Conversations.Summary`

- `get(conversationId:_:)`: `GET /v1/convai/conversations/{conversationId}/summary`

### `ElevenLabsContracts1.V1.Convai.Conversations.Tags`

- `create(conversationId:_:)`: `POST /v1/convai/conversations/{conversationId}/tags`
- `delete(conversationId:tagId:)`: `DELETE /v1/convai/conversations/{conversationId}/tags/{tagId}`

### `ElevenLabsContracts1.V1.Convai.Conversations.Turns`

- `get(conversationId:turnId:)`: `GET /v1/convai/conversations/{conversationId}/turns/{turnId}`

### `ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events`

- `get(conversationId:turnId:_:)`: `GET /v1/convai/conversations/{conversationId}/turns/{turnId}/events`

### `ElevenLabsContracts1.V1.Convai.Exotel.OutboundCall`

- `create(_:)`: `POST /v1/convai/exotel/outbound-call`

### `ElevenLabsContracts1.V1.Convai.Issues`

- `list(_:)`: `GET /v1/convai/issues`
- `create(_:)`: `POST /v1/convai/issues`
- `get(issueId:)`: `GET /v1/convai/issues/{issueId}`
- `update(issueId:_:)`: `PATCH /v1/convai/issues/{issueId}`
- `delete(issueId:)`: `DELETE /v1/convai/issues/{issueId}`
- `comments(issueId:_:)`: `POST /v1/convai/issues/{issueId}/comments`
- `merge(issueId:_:)`: `POST /v1/convai/issues/{issueId}/merge`
- `turnComments(issueId:_:)`: `POST /v1/convai/issues/{issueId}/turn-comments`

### `ElevenLabsContracts1.V1.Convai.Tags`

- `list(_:)`: `GET /v1/convai/tags`
- `create(_:)`: `POST /v1/convai/tags`
- `get(tagId:)`: `GET /v1/convai/tags/{tagId}`
- `update(tagId:_:)`: `PATCH /v1/convai/tags/{tagId}`
- `delete(tagId:)`: `DELETE /v1/convai/tags/{tagId}`

### `ElevenLabsContracts1.V1.Convai.TestInvocations`

- `list(_:)`: `GET /v1/convai/test-invocations`
- `get(testInvocationId:)`: `GET /v1/convai/test-invocations/{testInvocationId}`
- `update(testInvocationId:_:)`: `PATCH /v1/convai/test-invocations/{testInvocationId}`
- `cancel(testInvocationId:)`: `POST /v1/convai/test-invocations/{testInvocationId}/cancel`
- `resubmit(testInvocationId:_:)`: `POST /v1/convai/test-invocations/{testInvocationId}/resubmit`

### `ElevenLabsContracts1.V1.Convai.TriageTickets`

- `list(_:)`: `GET /v1/convai/triage-tickets`
- `create(_:)`: `POST /v1/convai/triage-tickets`
- `get(agentqaTicketId:)`: `GET /v1/convai/triage-tickets/{agentqaTicketId}`
- `update(agentqaTicketId:_:)`: `PATCH /v1/convai/triage-tickets/{agentqaTicketId}`
- `delete(agentqaTicketId:)`: `DELETE /v1/convai/triage-tickets/{agentqaTicketId}`
- `comments(agentqaTicketId:_:)`: `POST /v1/convai/triage-tickets/{agentqaTicketId}/comments`
- `merge(agentqaTicketId:_:)`: `POST /v1/convai/triage-tickets/{agentqaTicketId}/merge`
- `turnComments(agentqaTicketId:_:)`: `POST /v1/convai/triage-tickets/{agentqaTicketId}/turn-comments`

### `ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall`

- `create(_:)`: `POST /v1/convai/twilio/outbound-call`

### `ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall`

- `create(_:)`: `POST /v1/convai/twilio/register-call`

### `ElevenLabsContracts1.V1.Convai.Users`

- `list(_:)`: `GET /v1/convai/users`

### `ElevenLabsContracts1.V1.Convai.Users.FindByIdentity`

- `create(_:)`: `POST /v1/convai/users/find-by-identity`

### `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall`

- `create(_:)`: `POST /v1/convai/whatsapp/outbound-call`

### `ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage`

- `create(_:)`: `POST /v1/convai/whatsapp/outbound-message`

### `ElevenLabsContracts2.V1.Convai.AnalysisItems`

- `list(_:)`: `GET /v1/convai/analysis-items`
- `create(_:)`: `POST /v1/convai/analysis-items`
- `get(analysisItemId:)`: `GET /v1/convai/analysis-items/{analysisItemId}`
- `update(analysisItemId:_:)`: `PATCH /v1/convai/analysis-items/{analysisItemId}`
- `delete(analysisItemId:_:)`: `DELETE /v1/convai/analysis-items/{analysisItemId}`
- `copy(analysisItemId:)`: `POST /v1/convai/analysis-items/{analysisItemId}/copy`

### `ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments`

- `update(analysisItemId:_:)`: `PATCH /v1/convai/analysis-items/{analysisItemId}/attachments`

### `ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents`

- `get(analysisItemId:_:)`: `GET /v1/convai/analysis-items/{analysisItemId}/dependent-agents`

### `ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions`

- `list(analysisItemId:_:)`: `GET /v1/convai/analysis-items/{analysisItemId}/versions`

### `ElevenLabsContracts2.V1.Convai.Analytics.LiveCount`

- `get(_:)`: `GET /v1/convai/analytics/live-count`

### `ElevenLabsContracts2.V1.Convai.BatchCalling`

- `get(batchId:)`: `GET /v1/convai/batch-calling/{batchId}`
- `delete(batchId:)`: `DELETE /v1/convai/batch-calling/{batchId}`
- `cancel(batchId:)`: `POST /v1/convai/batch-calling/{batchId}/cancel`
- `retry(batchId:)`: `POST /v1/convai/batch-calling/{batchId}/retry`

### `ElevenLabsContracts2.V1.Convai.BatchCalling.Export`

- `get(batchId:_:)`: `GET /v1/convai/batch-calling/{batchId}/export`

### `ElevenLabsContracts2.V1.Convai.BatchCalling.Submit`

- `create(_:)`: `POST /v1/convai/batch-calling/submit`

### `ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace`

- `list(_:)`: `GET /v1/convai/batch-calling/workspace`

### `ElevenLabsContracts2.V1.Convai.EnvironmentVariables`

- `list(_:)`: `GET /v1/convai/environment-variables`
- `create(_:)`: `POST /v1/convai/environment-variables`
- `get(envVarId:)`: `GET /v1/convai/environment-variables/{envVarId}`
- `update(envVarId:_:)`: `PATCH /v1/convai/environment-variables/{envVarId}`
- `delete(envVarId:)`: `DELETE /v1/convai/environment-variables/{envVarId}`

### `ElevenLabsContracts2.V1.Convai.Environments`

- `list()`: `GET /v1/convai/environments`
- `create(_:)`: `POST /v1/convai/environments`
- `delete(environment:)`: `DELETE /v1/convai/environments/{environment}`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase`

- `list(_:)`: `GET /v1/convai/knowledge-base`
- `create(_:_:)`: `POST /v1/convai/knowledge-base`
- `get(documentationId:_:)`: `GET /v1/convai/knowledge-base/{documentationId}`
- `update(documentationId:_:)`: `PATCH /v1/convai/knowledge-base/{documentationId}`
- `delete(documentationId:_:)`: `DELETE /v1/convai/knowledge-base/{documentationId}`
- `refresh(documentationId:)`: `POST /v1/convai/knowledge-base/{documentationId}/refresh`
- `move(documentId:_:)`: `POST /v1/convai/knowledge-base/{documentId}/move`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete`

- `create(_:)`: `POST /v1/convai/knowledge-base/bulk-delete`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove`

- `create(_:)`: `POST /v1/convai/knowledge-base/bulk-move`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk`

- `get(documentationId:chunkId:_:)`: `GET /v1/convai/knowledge-base/{documentationId}/chunk/{chunkId}`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride`

- `get(documentationId:)`: `GET /v1/convai/knowledge-base/{documentationId}/chunking-override`
- `update(documentationId:_:)`: `PATCH /v1/convai/knowledge-base/{documentationId}/chunking-override`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks`

- `list(documentationId:_:)`: `GET /v1/convai/knowledge-base/{documentationId}/chunks`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Content`

- `get(documentationId:)`: `GET /v1/convai/knowledge-base/{documentationId}/content`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl`

- `list(_:)`: `GET /v1/convai/knowledge-base/crawl`
- `create(_:)`: `POST /v1/convai/knowledge-base/crawl`
- `get(crawlJobId:)`: `GET /v1/convai/knowledge-base/crawl/{crawlJobId}`
- `cancel(crawlJobId:)`: `POST /v1/convai/knowledge-base/crawl/{crawlJobId}/cancel`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents`

- `get(documentationId:_:)`: `GET /v1/convai/knowledge-base/{documentationId}/dependent-agents`
- `create(_:_:)`: `POST /v1/convai/knowledge-base/dependent-agents`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.File`

- `create(_:)`: `POST /v1/convai/knowledge-base/file`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder`

- `create(_:)`: `POST /v1/convai/knowledge-base/folder`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex`

- `get()`: `GET /v1/convai/knowledge-base/rag-index`
- `create(_:)`: `POST /v1/convai/knowledge-base/rag-index`
- `get(documentationId:)`: `GET /v1/convai/knowledge-base/{documentationId}/rag-index`
- `create(documentationId:_:)`: `POST /v1/convai/knowledge-base/{documentationId}/rag-index`
- `delete(documentationId:ragIndexId:)`: `DELETE /v1/convai/knowledge-base/{documentationId}/rag-index/{ragIndexId}`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search`

- `list(_:)`: `GET /v1/convai/knowledge-base/search`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.SourceFileUrl`

- `get(documentationId:)`: `GET /v1/convai/knowledge-base/{documentationId}/source-file-url`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries`

- `get(_:)`: `GET /v1/convai/knowledge-base/summaries`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text`

- `create(_:)`: `POST /v1/convai/knowledge-base/text`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile`

- `update(documentationId:_:)`: `PATCH /v1/convai/knowledge-base/{documentationId}/update-file`

### `ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url`

- `create(_:)`: `POST /v1/convai/knowledge-base/url`

### `ElevenLabsContracts2.V1.Convai.Llm.List`

- `list()`: `GET /v1/convai/llm/list`

### `ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate`

- `create(_:)`: `POST /v1/convai/llm-usage/calculate`

### `ElevenLabsContracts2.V1.Convai.McpServers`

- `list()`: `GET /v1/convai/mcp-servers`
- `create(_:)`: `POST /v1/convai/mcp-servers`
- `get(mcpServerId:)`: `GET /v1/convai/mcp-servers/{mcpServerId}`
- `update(mcpServerId:_:)`: `PATCH /v1/convai/mcp-servers/{mcpServerId}`
- `delete(mcpServerId:)`: `DELETE /v1/convai/mcp-servers/{mcpServerId}`

### `ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy`

- `update(mcpServerId:_:)`: `PATCH /v1/convai/mcp-servers/{mcpServerId}/approval-policy`

### `ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals`

- `create(mcpServerId:_:)`: `POST /v1/convai/mcp-servers/{mcpServerId}/tool-approvals`
- `delete(mcpServerId:toolName:)`: `DELETE /v1/convai/mcp-servers/{mcpServerId}/tool-approvals/{toolName}`

### `ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs`

- `create(mcpServerId:_:_:)`: `POST /v1/convai/mcp-servers/{mcpServerId}/tool-configs`
- `get(mcpServerId:toolName:)`: `GET /v1/convai/mcp-servers/{mcpServerId}/tool-configs/{toolName}`
- `update(mcpServerId:toolName:_:_:)`: `PATCH /v1/convai/mcp-servers/{mcpServerId}/tool-configs/{toolName}`
- `delete(mcpServerId:toolName:)`: `DELETE /v1/convai/mcp-servers/{mcpServerId}/tool-configs/{toolName}`

### `ElevenLabsContracts2.V1.Convai.McpServers.Tools`

- `list(mcpServerId:_:)`: `GET /v1/convai/mcp-servers/{mcpServerId}/tools`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention`

- `list(_:)`: `GET /v1/convai/outbound-campaigns/attention`
- `retry(attentionId:)`: `POST /v1/convai/outbound-campaigns/attention/{attentionId}/retry`
- `resolve(attentionId:_:)`: `POST /v1/convai/outbound-campaigns/attention/{attentionId}/resolve`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns`

- `list(_:)`: `GET /v1/convai/outbound-campaigns/campaigns`
- `get(campaignId:)`: `GET /v1/convai/outbound-campaigns/campaigns/{campaignId}`
- `pause(campaignId:)`: `POST /v1/convai/outbound-campaigns/campaigns/{campaignId}/pause`
- `resume(campaignId:)`: `POST /v1/convai/outbound-campaigns/campaigns/{campaignId}/resume`
- `stop(campaignId:)`: `POST /v1/convai/outbound-campaigns/campaigns/{campaignId}/stop`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls`

- `list(campaignId:_:)`: `GET /v1/convai/outbound-campaigns/campaigns/{campaignId}/calls`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export`

- `get(campaignId:_:)`: `GET /v1/convai/outbound-campaigns/campaigns/{campaignId}/export`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.FollowUpRequests`

- `get(campaignId:)`: `GET /v1/convai/outbound-campaigns/campaigns/{campaignId}/follow-up-requests`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads`

- `list(campaignId:_:)`: `GET /v1/convai/outbound-campaigns/campaigns/{campaignId}/leads`
- `create(campaignId:_:)`: `POST /v1/convai/outbound-campaigns/campaigns/{campaignId}/leads`
- `get(campaignId:leadId:)`: `GET /v1/convai/outbound-campaigns/campaigns/{campaignId}/leads/{leadId}`
- `delete(campaignId:leadId:)`: `DELETE /v1/convai/outbound-campaigns/campaigns/{campaignId}/leads/{leadId}`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.PauseAll`

- `create()`: `POST /v1/convai/outbound-campaigns/campaigns/pause-all`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Progress`

- `get(campaignId:)`: `GET /v1/convai/outbound-campaigns/campaigns/{campaignId}/progress`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.StopAll`

- `create()`: `POST /v1/convai/outbound-campaigns/campaigns/stop-all`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit`

- `create(_:)`: `POST /v1/convai/outbound-campaigns/campaigns/submit`

### `ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config`

- `get()`: `GET /v1/convai/outbound-campaigns/config`
- `replace(_:)`: `PUT /v1/convai/outbound-campaigns/config`

### `ElevenLabsContracts2.V1.Convai.PhoneNumbers`

- `list(_:)`: `GET /v1/convai/phone-numbers`
- `create(_:)`: `POST /v1/convai/phone-numbers`
- `get(phoneNumberId:)`: `GET /v1/convai/phone-numbers/{phoneNumberId}`
- `update(phoneNumberId:_:)`: `PATCH /v1/convai/phone-numbers/{phoneNumberId}`
- `delete(phoneNumberId:)`: `DELETE /v1/convai/phone-numbers/{phoneNumberId}`

### `ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages`

- `list(phoneNumberId:_:)`: `GET /v1/convai/phone-numbers/{phoneNumberId}/sip-messages`

### `ElevenLabsContracts2.V1.Convai.Realtime.ClientSecrets`

- `create(_:)`: `POST /v1/convai/realtime/client_secrets`

### `ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups`

- `list(_:)`: `GET /v1/convai/realtime/conversation-groups`
- `create(_:)`: `POST /v1/convai/realtime/conversation-groups`
- `get(conversationGroupId:)`: `GET /v1/convai/realtime/conversation-groups/{conversationGroupId}`
- `update(conversationGroupId:_:)`: `PATCH /v1/convai/realtime/conversation-groups/{conversationGroupId}`
- `delete(conversationGroupId:)`: `DELETE /v1/convai/realtime/conversation-groups/{conversationGroupId}`

### `ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup`

- `replace(conversationId:_:)`: `PUT /v1/convai/realtime/conversations/{conversationId}/conversation-group`
- `delete(conversationId:)`: `DELETE /v1/convai/realtime/conversations/{conversationId}/conversation-group`

### `ElevenLabsContracts2.V1.Convai.Secrets`

- `list(_:)`: `GET /v1/convai/secrets`
- `create(_:)`: `POST /v1/convai/secrets`
- `get(secretId:)`: `GET /v1/convai/secrets/{secretId}`
- `update(secretId:_:)`: `PATCH /v1/convai/secrets/{secretId}`
- `delete(secretId:)`: `DELETE /v1/convai/secrets/{secretId}`

### `ElevenLabsContracts2.V1.Convai.Secrets.Dependencies`

- `get(secretId:resourceType:_:)`: `GET /v1/convai/secrets/{secretId}/dependencies/{resourceType}`

### `ElevenLabsContracts2.V1.Convai.Settings`

- `get()`: `GET /v1/convai/settings`
- `update(_:)`: `PATCH /v1/convai/settings`

### `ElevenLabsContracts2.V1.Convai.Settings.Dashboard`

- `get()`: `GET /v1/convai/settings/dashboard`
- `update(_:)`: `PATCH /v1/convai/settings/dashboard`

### `ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall`

- `create(_:)`: `POST /v1/convai/sip-trunk/outbound-call`

### `ElevenLabsContracts2.V1.Convai.Tools`

- `list(_:)`: `GET /v1/convai/tools`
- `create(_:)`: `POST /v1/convai/tools`
- `get(toolId:_:)`: `GET /v1/convai/tools/{toolId}`
- `update(toolId:_:)`: `PATCH /v1/convai/tools/{toolId}`
- `delete(toolId:_:)`: `DELETE /v1/convai/tools/{toolId}`

### `ElevenLabsContracts2.V1.Convai.Tools.DependentAgents`

- `get(toolId:_:)`: `GET /v1/convai/tools/{toolId}/dependent-agents`

### `ElevenLabsContracts2.V1.Convai.Tools.Executions`

- `list(toolId:_:)`: `GET /v1/convai/tools/{toolId}/executions`

### `ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers`

- `list(_:)`: `GET /v1/convai/v2/phone-numbers`

### `ElevenLabsContracts2.V1.Convai.WhatsappAccounts`

- `get(phoneNumberId:)`: `GET /v1/convai/whatsapp-accounts/{phoneNumberId}`
- `update(phoneNumberId:_:)`: `PATCH /v1/convai/whatsapp-accounts/{phoneNumberId}`
- `delete(phoneNumberId:)`: `DELETE /v1/convai/whatsapp-accounts/{phoneNumberId}`
- `list(_:)`: `GET /v1/convai/whatsapp-accounts`

### `ElevenLabsContracts3.V1.AudioEffects.Catalog`

- `get()`: `GET /v1/audio-effects/catalog`

### `ElevenLabsContracts3.V1.AudioIsolation`

- `create(_:)`: `POST /v1/audio-isolation`

### `ElevenLabsContracts3.V1.AudioIsolation.History`

- `list(_:)`: `GET /v1/audio-isolation/history`
- `delete(historyItemId:)`: `DELETE /v1/audio-isolation/history/{historyItemId}`

### `ElevenLabsContracts3.V1.AudioIsolation.Stream`

- `create(_:)`: `POST /v1/audio-isolation/stream`

### `ElevenLabsContracts3.V1.AudioNative`

- `create(_:)`: `POST /v1/audio-native`
- `contentProjectId(projectId:_:)`: `POST /v1/audio-native/{projectId}/content`

### `ElevenLabsContracts3.V1.AudioNative.Content`

- `create(_:)`: `POST /v1/audio-native/content`

### `ElevenLabsContracts3.V1.AudioNative.Settings`

- `get(projectId:)`: `GET /v1/audio-native/{projectId}/settings`

### `ElevenLabsContracts3.V1.Dubbing`

- `list(_:)`: `GET /v1/dubbing`
- `create(_:)`: `POST /v1/dubbing`
- `get(dubbingId:)`: `GET /v1/dubbing/{dubbingId}`
- `delete(dubbingId:)`: `DELETE /v1/dubbing/{dubbingId}`

### `ElevenLabsContracts3.V1.Dubbing.Audio`

- `get(dubbingId:languageCode:)`: `GET /v1/dubbing/{dubbingId}/audio/{languageCode}`

### `ElevenLabsContracts3.V1.Dubbing.Project`

- `list(_:)`: `GET /v1/dubbing/project`
- `create(_:)`: `POST /v1/dubbing/project`
- `get(projectId:)`: `GET /v1/dubbing/project/{projectId}`
- `delete(projectId:)`: `DELETE /v1/dubbing/project/{projectId}`

### `ElevenLabsContracts3.V1.Dubbing.Project.Language`

- `list(projectId:_:)`: `GET /v1/dubbing/project/{projectId}/language`
- `create(projectId:_:)`: `POST /v1/dubbing/project/{projectId}/language`
- `get(projectId:languageId:)`: `GET /v1/dubbing/project/{projectId}/language/{languageId}`
- `delete(projectId:languageId:)`: `DELETE /v1/dubbing/project/{projectId}/language/{languageId}`

### `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript`

- `get(projectId:languageId:)`: `GET /v1/dubbing/project/{projectId}/language/{languageId}/transcript`

### `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate`

- `create(projectId:languageId:_:)`: `POST /v1/dubbing/project/{projectId}/language/{languageId}/transcript/regenerate`

### `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment`

- `update(projectId:languageId:segmentId:_:)`: `PATCH /v1/dubbing/project/{projectId}/language/{languageId}/transcript/segment/{segmentId}`

### `ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segments`

- `update(projectId:languageId:_:)`: `PATCH /v1/dubbing/project/{projectId}/language/{languageId}/transcript/segments`

### `ElevenLabsContracts3.V1.Dubbing.Project.Transcript`

- `get(projectId:)`: `GET /v1/dubbing/project/{projectId}/transcript`

### `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment`

- `update(projectId:segmentId:_:)`: `PATCH /v1/dubbing/project/{projectId}/transcript/segment/{segmentId}`
- `delete(projectId:segmentId:)`: `DELETE /v1/dubbing/project/{projectId}/transcript/segment/{segmentId}`
- `create(projectId:_:)`: `POST /v1/dubbing/project/{projectId}/transcript/segment`

### `ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments`

- `update(projectId:_:)`: `PATCH /v1/dubbing/project/{projectId}/transcript/segments`

### `ElevenLabsContracts3.V1.Dubbing.Resource`

- `get(dubbingId:)`: `GET /v1/dubbing/resource/{dubbingId}`
- `language(dubbingId:_:)`: `POST /v1/dubbing/resource/{dubbingId}/language`
- `migrateSegments(dubbingId:_:)`: `POST /v1/dubbing/resource/{dubbingId}/migrate-segments`
- `transcribe(dubbingId:_:)`: `POST /v1/dubbing/resource/{dubbingId}/transcribe`
- `translate(dubbingId:_:)`: `POST /v1/dubbing/resource/{dubbingId}/translate`
- `dub(dubbingId:_:)`: `POST /v1/dubbing/resource/{dubbingId}/dub`

### `ElevenLabsContracts3.V1.Dubbing.Resource.Render`

- `create(dubbingId:language:_:)`: `POST /v1/dubbing/resource/{dubbingId}/render/{language}`

### `ElevenLabsContracts3.V1.Dubbing.Resource.Segment`

- `update(dubbingId:segmentId:language:_:)`: `PATCH /v1/dubbing/resource/{dubbingId}/segment/{segmentId}/{language}`
- `delete(dubbingId:segmentId:)`: `DELETE /v1/dubbing/resource/{dubbingId}/segment/{segmentId}`

### `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker`

- `segment(dubbingId:speakerId:_:)`: `POST /v1/dubbing/resource/{dubbingId}/speaker/{speakerId}/segment`
- `update(dubbingId:speakerId:_:)`: `PATCH /v1/dubbing/resource/{dubbingId}/speaker/{speakerId}`
- `create(dubbingId:_:)`: `POST /v1/dubbing/resource/{dubbingId}/speaker`

### `ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.SimilarVoices`

- `get(dubbingId:speakerId:)`: `GET /v1/dubbing/resource/{dubbingId}/speaker/{speakerId}/similar-voices`

### `ElevenLabsContracts3.V1.Dubbing.Transcript`

- `get(dubbingId:languageCode:_:)`: `GET /v1/dubbing/{dubbingId}/transcript/{languageCode}`

### `ElevenLabsContracts3.V1.Dubbing.Transcripts.Format`

- `get(dubbingId:languageCode:formatType:)`: `GET /v1/dubbing/{dubbingId}/transcripts/{languageCode}/format/{formatType}`

### `ElevenLabsContracts3.V1.History`

- `list(_:)`: `GET /v1/history`
- `get(historyItemId:)`: `GET /v1/history/{historyItemId}`
- `delete(historyItemId:)`: `DELETE /v1/history/{historyItemId}`

### `ElevenLabsContracts3.V1.History.Audio`

- `get(historyItemId:)`: `GET /v1/history/{historyItemId}/audio`

### `ElevenLabsContracts3.V1.History.Download`

- `create(_:)`: `POST /v1/history/download`

### `ElevenLabsContracts3.V1.SoundGeneration`

- `create(_:_:)`: `POST /v1/sound-generation`

### `ElevenLabsContracts3.V1.Studio.Podcasts`

- `create(_:_:)`: `POST /v1/studio/podcasts`

### `ElevenLabsContracts3.V1.Studio.Projects`

- `pronunciationDictionaries(projectId:_:)`: `POST /v1/studio/projects/{projectId}/pronunciation-dictionaries`
- `list()`: `GET /v1/studio/projects`
- `create(_:)`: `POST /v1/studio/projects`
- `get(projectId:_:)`: `GET /v1/studio/projects/{projectId}`
- `update(projectId:_:)`: `POST /v1/studio/projects/{projectId}`
- `delete(projectId:)`: `DELETE /v1/studio/projects/{projectId}`
- `content(projectId:_:)`: `POST /v1/studio/projects/{projectId}/content`
- `convert(projectId:_:)`: `POST /v1/studio/projects/{projectId}/convert`

### `ElevenLabsContracts3.V1.Studio.Projects.Chapters`

- `convert(projectId:chapterId:_:)`: `POST /v1/studio/projects/{projectId}/chapters/{chapterId}/convert`
- `list(projectId:)`: `GET /v1/studio/projects/{projectId}/chapters`
- `create(projectId:_:)`: `POST /v1/studio/projects/{projectId}/chapters`
- `get(projectId:chapterId:)`: `GET /v1/studio/projects/{projectId}/chapters/{chapterId}`
- `update(projectId:chapterId:_:)`: `POST /v1/studio/projects/{projectId}/chapters/{chapterId}`
- `delete(projectId:chapterId:)`: `DELETE /v1/studio/projects/{projectId}/chapters/{chapterId}`

### `ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots`

- `list(projectId:chapterId:)`: `GET /v1/studio/projects/{projectId}/chapters/{chapterId}/snapshots`
- `get(projectId:chapterId:chapterSnapshotId:)`: `GET /v1/studio/projects/{projectId}/chapters/{chapterId}/snapshots/{chapterSnapshotId}`
- `stream(projectId:chapterId:chapterSnapshotId:_:)`: `POST /v1/studio/projects/{projectId}/chapters/{chapterId}/snapshots/{chapterSnapshotId}/stream`

### `ElevenLabsContracts3.V1.Studio.Projects.MutedTracks`

- `get(projectId:)`: `GET /v1/studio/projects/{projectId}/muted-tracks`

### `ElevenLabsContracts3.V1.Studio.Projects.Snapshots`

- `list(projectId:)`: `GET /v1/studio/projects/{projectId}/snapshots`
- `get(projectId:projectSnapshotId:)`: `GET /v1/studio/projects/{projectId}/snapshots/{projectSnapshotId}`
- `stream(projectId:projectSnapshotId:_:)`: `POST /v1/studio/projects/{projectId}/snapshots/{projectSnapshotId}/stream`
- `archive(projectId:projectSnapshotId:)`: `POST /v1/studio/projects/{projectId}/snapshots/{projectSnapshotId}/archive`

### `ElevenLabsContracts3.V1.TextToDialogue`

- `create(_:_:)`: `POST /v1/text-to-dialogue`

### `ElevenLabsContracts3.V1.TextToDialogue.Stream`

- `create(_:_:)`: `POST /v1/text-to-dialogue/stream`

### `ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps`

- `create(_:_:)`: `POST /v1/text-to-dialogue/stream/with-timestamps`

### `ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps`

- `create(_:_:)`: `POST /v1/text-to-dialogue/with-timestamps`

### `ElevenLabsContracts3.V1.TextToSpeech`

- `convert(voiceId:_:_:)`: `POST /v1/text-to-speech/{voiceId}`
- `withTimestamps(voiceId:_:_:)`: `POST /v1/text-to-speech/{voiceId}/with-timestamps`

### `ElevenLabsContracts3.V1.TextToSpeech.Stream`

- `callAsFunction(voiceId:_:_:)`: `POST /v1/text-to-speech/{voiceId}/stream`

### `ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps`

- `create(voiceId:_:_:)`: `POST /v1/text-to-speech/{voiceId}/stream/with-timestamps`

### `ElevenLabsContracts3.V1.TextToVoice`

- `create(_:)`: `POST /v1/text-to-voice`
- `remix(voiceId:_:_:)`: `POST /v1/text-to-voice/{voiceId}/remix`

### `ElevenLabsContracts3.V1.TextToVoice.CreatePreviews`

- `create(_:_:)`: `POST /v1/text-to-voice/create-previews`

### `ElevenLabsContracts3.V1.TextToVoice.Design`

- `create(_:_:)`: `POST /v1/text-to-voice/design`

### `ElevenLabsContracts3.V1.TextToVoice.Stream`

- `get(generatedVoiceId:)`: `GET /v1/text-to-voice/{generatedVoiceId}/stream`

### `ElevenLabsContracts3.V1.User`

- `get(_:)`: `GET /v1/user`

### `ElevenLabsContracts3.V1.User.Subscription`

- `get()`: `GET /v1/user/subscription`

### `ElevenLabsContracts3.V1.VoiceChanger`

- `convert(voiceId:_:_:)`: `POST /v1/voice-changer/{voiceId}`
- `stream(voiceId:_:_:)`: `POST /v1/voice-changer/{voiceId}/stream`

### `ElevenLabsContracts3.V1.Voices`

- `list(_:)`: `GET /v1/voices`
- `get(voiceId:_:)`: `GET /v1/voices/{voiceId}`
- `delete(voiceId:)`: `DELETE /v1/voices/{voiceId}`
- `edit(voiceId:_:)`: `POST /v1/voices/{voiceId}/edit`
- `replicateToIsolatedEnvironment(voiceId:_:)`: `POST /v1/voices/{voiceId}/replicate-to-isolated-environment`

### `ElevenLabsContracts3.V1.Voices.Accents`

- `get(_:)`: `GET /v1/voices/accents`

### `ElevenLabsContracts3.V1.Voices.Add`

- `create(_:)`: `POST /v1/voices/add`
- `share(publicUserId:voiceId:_:)`: `POST /v1/voices/add/{publicUserId}/{voiceId}`

### `ElevenLabsContracts3.V1.Voices.Collections`

- `list()`: `GET /v1/voices/collections`
- `create(_:)`: `POST /v1/voices/collections`
- `get(collectionId:)`: `GET /v1/voices/collections/{collectionId}`
- `update(collectionId:_:)`: `PATCH /v1/voices/collections/{collectionId}`
- `delete(collectionId:)`: `DELETE /v1/voices/collections/{collectionId}`

### `ElevenLabsContracts3.V1.Voices.Collections.Voice`

- `add(collectionId:voiceId:)`: `POST /v1/voices/collections/{collectionId}/voice/{voiceId}`
- `delete(collectionId:voiceId:)`: `DELETE /v1/voices/collections/{collectionId}/voice/{voiceId}`

### `ElevenLabsContracts3.V1.Voices.Pvc`

- `create(_:)`: `POST /v1/voices/pvc`
- `update(voiceId:_:)`: `POST /v1/voices/pvc/{voiceId}`
- `train(voiceId:_:)`: `POST /v1/voices/pvc/{voiceId}/train`
- `verification(voiceId:_:)`: `POST /v1/voices/pvc/{voiceId}/verification`

### `ElevenLabsContracts3.V1.Voices.Pvc.Captcha`

- `get(voiceId:)`: `GET /v1/voices/pvc/{voiceId}/captcha`
- `create(voiceId:_:)`: `POST /v1/voices/pvc/{voiceId}/captcha`

### `ElevenLabsContracts3.V1.Voices.Pvc.Samples`

- `create(voiceId:_:)`: `POST /v1/voices/pvc/{voiceId}/samples`
- `update(voiceId:sampleId:_:)`: `POST /v1/voices/pvc/{voiceId}/samples/{sampleId}`
- `delete(voiceId:sampleId:)`: `DELETE /v1/voices/pvc/{voiceId}/samples/{sampleId}`
- `separateSpeakers(voiceId:sampleId:)`: `POST /v1/voices/pvc/{voiceId}/samples/{sampleId}/separate-speakers`

### `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio`

- `get(voiceId:sampleId:_:)`: `GET /v1/voices/pvc/{voiceId}/samples/{sampleId}/audio`

### `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers`

- `get(voiceId:sampleId:)`: `GET /v1/voices/pvc/{voiceId}/samples/{sampleId}/speakers`

### `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Audio`

- `get(voiceId:sampleId:speakerId:)`: `GET /v1/voices/pvc/{voiceId}/samples/{sampleId}/speakers/{speakerId}/audio`

### `ElevenLabsContracts3.V1.Voices.Pvc.Samples.Waveform`

- `get(voiceId:sampleId:)`: `GET /v1/voices/pvc/{voiceId}/samples/{sampleId}/waveform`

### `ElevenLabsContracts3.V1.Voices.Samples`

- `delete(voiceId:sampleId:)`: `DELETE /v1/voices/{voiceId}/samples/{sampleId}`

### `ElevenLabsContracts3.V1.Voices.Samples.Audio`

- `get(voiceId:sampleId:)`: `GET /v1/voices/{voiceId}/samples/{sampleId}/audio`

### `ElevenLabsContracts3.V1.Voices.Settings`

- `get(voiceId:)`: `GET /v1/voices/{voiceId}/settings`

### `ElevenLabsContracts3.V1.Voices.Settings.Default`

- `get()`: `GET /v1/voices/settings/default`

### `ElevenLabsContracts3.V1.Voices.Settings.Edit`

- `create(voiceId:_:)`: `POST /v1/voices/{voiceId}/settings/edit`

### `ElevenLabsContracts4.V1.ContentProvenance.Watermark`

- `create(_:)`: `POST /v1/content-provenance/watermark`

### `ElevenLabsContracts4.V1.ForcedAlignment`

- `create(_:)`: `POST /v1/forced-alignment`

### `ElevenLabsContracts4.V1.Lipsync`

- `create(_:)`: `POST /v1/lipsync`
- `get(lipsyncId:)`: `GET /v1/lipsync/{lipsyncId}`
- `delete(lipsyncId:)`: `DELETE /v1/lipsync/{lipsyncId}`

### `ElevenLabsContracts4.V1.Models`

- `list()`: `GET /v1/models`

### `ElevenLabsContracts4.V1.Music`

- `create(_:_:)`: `POST /v1/music`

### `ElevenLabsContracts4.V1.Music.Detailed`

- `create(_:_:)`: `POST /v1/music/detailed`

### `ElevenLabsContracts4.V1.Music.Detailed.Stream`

- `create(_:_:)`: `POST /v1/music/detailed/stream`

### `ElevenLabsContracts4.V1.Music.Finetunes`

- `list(_:)`: `GET /v1/music/finetunes`
- `create(_:)`: `POST /v1/music/finetunes`
- `get(finetuneId:)`: `GET /v1/music/finetunes/{finetuneId}`
- `update(finetuneId:_:)`: `PATCH /v1/music/finetunes/{finetuneId}`
- `delete(finetuneId:)`: `DELETE /v1/music/finetunes/{finetuneId}`

### `ElevenLabsContracts4.V1.Music.Plan`

- `create(_:_:)`: `POST /v1/music/plan`

### `ElevenLabsContracts4.V1.Music.StemSeparation`

- `create(_:_:)`: `POST /v1/music/stem-separation`

### `ElevenLabsContracts4.V1.Music.Stream`

- `create(_:_:)`: `POST /v1/music/stream`

### `ElevenLabsContracts4.V1.Music.Upload`

- `create(_:)`: `POST /v1/music/upload`

### `ElevenLabsContracts4.V1.Music.VideoToMusic`

- `create(_:_:)`: `POST /v1/music/video-to-music`

### `ElevenLabsContracts4.V1.Productions.Orders`

- `list(_:)`: `GET /v1/productions/orders`
- `create(_:)`: `POST /v1/productions/orders`
- `get(orderId:)`: `GET /v1/productions/orders/{orderId}`
- `update(orderId:_:)`: `PATCH /v1/productions/orders/{orderId}`
- `submit(orderId:)`: `POST /v1/productions/orders/{orderId}/submit`

### `ElevenLabsContracts4.V1.Productions.Orders.Deliverables`

- `list(orderId:)`: `GET /v1/productions/orders/{orderId}/deliverables`

### `ElevenLabsContracts4.V1.Productions.Orders.Items`

- `create(orderId:_:)`: `POST /v1/productions/orders/{orderId}/items`
- `delete(orderId:itemId:)`: `DELETE /v1/productions/orders/{orderId}/items/{itemId}`

### `ElevenLabsContracts4.V1.Productions.Orders.Languages`

- `list(orderItemKind:)`: `GET /v1/productions/orders/languages/{orderItemKind}`

### `ElevenLabsContracts4.V1.Productions.Orders.Media`

- `create(orderId:_:)`: `POST /v1/productions/orders/{orderId}/media`
- `get(orderId:mediaId:)`: `GET /v1/productions/orders/{orderId}/media/{mediaId}`

### `ElevenLabsContracts4.V1.PronunciationDictionaries`

- `get(pronunciationDictionaryId:)`: `GET /v1/pronunciation-dictionaries/{pronunciationDictionaryId}`
- `update(pronunciationDictionaryId:_:)`: `PATCH /v1/pronunciation-dictionaries/{pronunciationDictionaryId}`
- `setRules(pronunciationDictionaryId:_:)`: `POST /v1/pronunciation-dictionaries/{pronunciationDictionaryId}/set-rules`
- `addRules(pronunciationDictionaryId:_:)`: `POST /v1/pronunciation-dictionaries/{pronunciationDictionaryId}/add-rules`
- `removeRules(pronunciationDictionaryId:_:)`: `POST /v1/pronunciation-dictionaries/{pronunciationDictionaryId}/remove-rules`
- `list(_:)`: `GET /v1/pronunciation-dictionaries`

### `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile`

- `create(_:)`: `POST /v1/pronunciation-dictionaries/add-from-file`

### `ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules`

- `create(_:)`: `POST /v1/pronunciation-dictionaries/add-from-rules`

### `ElevenLabsContracts4.V1.PronunciationDictionaries.Download`

- `get(dictionaryId:versionId:)`: `GET /v1/pronunciation-dictionaries/{dictionaryId}/{versionId}/download`

### `ElevenLabsContracts4.V1.ServiceAccounts`

- `list()`: `GET /v1/service-accounts`
- `create(_:)`: `POST /v1/service-accounts`

### `ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys`

- `list(serviceAccountUserId:)`: `GET /v1/service-accounts/{serviceAccountUserId}/api-keys`
- `create(serviceAccountUserId:_:)`: `POST /v1/service-accounts/{serviceAccountUserId}/api-keys`
- `update(serviceAccountUserId:apiKeyId:_:)`: `PATCH /v1/service-accounts/{serviceAccountUserId}/api-keys/{apiKeyId}`
- `delete(serviceAccountUserId:apiKeyId:)`: `DELETE /v1/service-accounts/{serviceAccountUserId}/api-keys/{apiKeyId}`
- `disable(serviceAccountUserId:apiKeyId:)`: `POST /v1/service-accounts/{serviceAccountUserId}/api-keys/{apiKeyId}/disable`

### `ElevenLabsContracts4.V1.SharedVoices`

- `list(_:)`: `GET /v1/shared-voices`

### `ElevenLabsContracts4.V1.SimilarVoices`

- `create(_:_:)`: `POST /v1/similar-voices`

### `ElevenLabsContracts4.V1.SingleUseToken`

- `create(tokenType:_:)`: `POST /v1/single-use-token/{tokenType}`

### `ElevenLabsContracts4.V1.SpeechEngine`

- `list(_:)`: `GET /v1/speech-engine`
- `create(_:)`: `POST /v1/speech-engine`
- `get(speechEngineId:)`: `GET /v1/speech-engine/{speechEngineId}`
- `update(speechEngineId:_:)`: `PATCH /v1/speech-engine/{speechEngineId}`
- `delete(speechEngineId:)`: `DELETE /v1/speech-engine/{speechEngineId}`
- `duplicate(speechEngineId:_:)`: `POST /v1/speech-engine/{speechEngineId}/duplicate`

### `ElevenLabsContracts4.V1.SpeechToText`

- `create(_:_:)`: `POST /v1/speech-to-text`

### `ElevenLabsContracts4.V1.SpeechToText.Transcripts`

- `get(transcriptionId:)`: `GET /v1/speech-to-text/transcripts/{transcriptionId}`
- `delete(transcriptionId:)`: `DELETE /v1/speech-to-text/transcripts/{transcriptionId}`

### `ElevenLabsContracts4.V1.Support.Requesters`

- `list(_:)`: `GET /v1/support/requesters`

### `ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack`

- `create(_:)`: `POST /v1/support/requesters/sync/slack`

### `ElevenLabsContracts4.V1.Support.SlaPolicies`

- `list(_:)`: `GET /v1/support/sla-policies`
- `create(_:)`: `POST /v1/support/sla-policies`
- `get(policyId:)`: `GET /v1/support/sla-policies/{policyId}`
- `update(policyId:_:)`: `PATCH /v1/support/sla-policies/{policyId}`

### `ElevenLabsContracts4.V1.Support.Tags`

- `list(_:)`: `GET /v1/support/tags`
- `create(_:)`: `POST /v1/support/tags`
- `update(tagId:_:)`: `PATCH /v1/support/tags/{tagId}`

### `ElevenLabsContracts4.V1.Support.Tickets`

- `list(_:)`: `GET /v1/support/tickets`
- `create(_:)`: `POST /v1/support/tickets`
- `messages(ticketId:_:)`: `POST /v1/support/tickets/{ticketId}/messages`
- `get(ticketId:)`: `GET /v1/support/tickets/{ticketId}`
- `update(ticketId:_:)`: `PATCH /v1/support/tickets/{ticketId}`

### `ElevenLabsContracts4.V1.Usage.CharacterStats`

- `get(_:)`: `GET /v1/usage/character-stats`

### `ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime`

- `create(_:)`: `POST /v1/workspace/analytics/query/usage-by-product-over-time`

### `ElevenLabsContracts4.V1.Workspace.Analytics.Requests`

- `create(_:)`: `POST /v1/workspace/analytics/requests`

### `ElevenLabsContracts4.V1.Workspace.Analytics.Usage`

- `create(_:)`: `POST /v1/workspace/analytics/usage`

### `ElevenLabsContracts4.V1.Workspace.AuditLogs`

- `list(_:)`: `GET /v1/workspace/audit-logs`

### `ElevenLabsContracts4.V1.Workspace.AuthConnections`

- `list()`: `GET /v1/workspace/auth-connections`
- `create(_:)`: `POST /v1/workspace/auth-connections`
- `update(authConnectionId:_:)`: `PATCH /v1/workspace/auth-connections/{authConnectionId}`
- `delete(authConnectionId:)`: `DELETE /v1/workspace/auth-connections/{authConnectionId}`

### `ElevenLabsContracts4.V1.Workspace.Groups`

- `list()`: `GET /v1/workspace/groups`

### `ElevenLabsContracts4.V1.Workspace.Groups.Members`

- `callAsFunction(groupId:_:)`: `POST /v1/workspace/groups/{groupId}/members`

### `ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove`

- `create(groupId:_:)`: `POST /v1/workspace/groups/{groupId}/members/remove`

### `ElevenLabsContracts4.V1.Workspace.Groups.Search`

- `list(_:)`: `GET /v1/workspace/groups/search`

### `ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit`

- `replace(groupId:_:)`: `PUT /v1/workspace/groups/{groupId}/usage-limit`

### `ElevenLabsContracts4.V1.Workspace.Invites`

- `delete(_:)`: `DELETE /v1/workspace/invites`

### `ElevenLabsContracts4.V1.Workspace.Invites.Add`

- `create(_:)`: `POST /v1/workspace/invites/add`

### `ElevenLabsContracts4.V1.Workspace.Invites.AddBulk`

- `create(_:)`: `POST /v1/workspace/invites/add-bulk`

### `ElevenLabsContracts4.V1.Workspace.Members`

- `list()`: `GET /v1/workspace/members`
- `create(_:)`: `POST /v1/workspace/members`

### `ElevenLabsContracts4.V1.Workspace.Members.UsageLimit`

- `get(userId:)`: `GET /v1/workspace/members/{userId}/usage-limit`
- `replace(userId:_:)`: `PUT /v1/workspace/members/{userId}/usage-limit`

### `ElevenLabsContracts4.V1.Workspace.Resources`

- `get(resourceId:_:)`: `GET /v1/workspace/resources/{resourceId}`
- `share(resourceId:_:)`: `POST /v1/workspace/resources/{resourceId}/share`
- `unshare(resourceId:_:)`: `POST /v1/workspace/resources/{resourceId}/unshare`

### `ElevenLabsContracts4.V1.Workspace.Webhooks`

- `list(_:)`: `GET /v1/workspace/webhooks`
- `create(_:)`: `POST /v1/workspace/webhooks`
- `update(webhookId:_:)`: `PATCH /v1/workspace/webhooks/{webhookId}`
- `delete(webhookId:)`: `DELETE /v1/workspace/webhooks/{webhookId}`
- `test(webhookId:_:)`: `POST /v1/workspace/webhooks/{webhookId}/test`

### `ElevenLabsContracts4.V1.Workspace.Webhooks.Deliveries`

- `redeliver(webhookId:deliveryId:)`: `POST /v1/workspace/webhooks/{webhookId}/deliveries/{deliveryId}/redeliver`

### `ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable`

- `create(_:)`: `POST /v1/workspaces/api-keys/disable`

### `ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling`

- `create(_:)`: `POST /v1/workspaces/api-keys/third-party-disabling`

### `ElevenLabsContracts5.V1.Assets`

- `list(_:)`: `GET /v1/assets`
- `create(_:)`: `POST /v1/assets`
- `get(assetId:)`: `GET /v1/assets/{assetId}`
- `delete(assetId:)`: `DELETE /v1/assets/{assetId}`

### `ElevenLabsContracts5.V1.Flows.Image`

- `list(_:)`: `GET /v1/flows/image`
- `create(_:)`: `POST /v1/flows/image`
- `get(generationId:)`: `GET /v1/flows/image/{generationId}`

### `ElevenLabsContracts5.V1.Flows.Templates`

- `list(_:)`: `GET /v1/flows/templates`
- `get(templateId:_:)`: `GET /v1/flows/templates/{templateId}`

### `ElevenLabsContracts5.V1.Flows.Templates.Runs`

- `list(templateId:_:)`: `GET /v1/flows/templates/{templateId}/runs`
- `create(templateId:_:)`: `POST /v1/flows/templates/{templateId}/runs`
- `get(templateId:runId:)`: `GET /v1/flows/templates/{templateId}/runs/{runId}`

### `ElevenLabsContracts5.V1.Flows.TextToSpeech`

- `list(_:)`: `GET /v1/flows/text-to-speech`
- `create(_:)`: `POST /v1/flows/text-to-speech`
- `get(generationId:)`: `GET /v1/flows/text-to-speech/{generationId}`

### `ElevenLabsContracts5.V1.Flows.Video`

- `list(_:)`: `GET /v1/flows/video`
- `create(_:)`: `POST /v1/flows/video`
- `get(generationId:)`: `GET /v1/flows/video/{generationId}`

### `ElevenLabsContracts5.V1.Reception.AgentInfo`

- `get(_:)`: `GET /v1/reception/agent-info`
- `replace(_:_:)`: `PUT /v1/reception/agent-info`

### `ElevenLabsContracts5.V1.Reception.Assets`

- `list(_:)`: `GET /v1/reception/assets`
- `create(_:_:)`: `POST /v1/reception/assets`
- `get(assetId:_:)`: `GET /v1/reception/assets/{assetId}`
- `replace(assetId:_:_:)`: `PUT /v1/reception/assets/{assetId}`
- `delete(assetId:_:)`: `DELETE /v1/reception/assets/{assetId}`

### `ElevenLabsContracts5.V1.Reception.Conversations`

- `list(_:_:)`: `GET /v1/reception/conversations`
- `get(conversationId:_:)`: `GET /v1/reception/conversations/{conversationId}`

### `ElevenLabsContracts5.V1.Reception.Conversations.Recording`

- `get(conversationId:_:)`: `GET /v1/reception/conversations/{conversationId}/recording`

### `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents`

- `list(_:)`: `GET /v1/reception/customer-facing-agents`
- `update(agentId:_:_:)`: `PATCH /v1/reception/customer-facing-agents/{agentId}`
- `activate(agentId:_:)`: `POST /v1/reception/customer-facing-agents/{agentId}/activate`

### `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations`

- `list(agentId:_:_:)`: `GET /v1/reception/customer-facing-agents/{agentId}/conversations`

### `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures`

- `list(agentId:_:)`: `GET /v1/reception/customer-facing-agents/{agentId}/procedures`
- `create(agentId:_:_:)`: `POST /v1/reception/customer-facing-agents/{agentId}/procedures`
- `replace(agentId:procedureId:_:_:)`: `PUT /v1/reception/customer-facing-agents/{agentId}/procedures/{procedureId}`
- `delete(agentId:procedureId:_:)`: `DELETE /v1/reception/customer-facing-agents/{agentId}/procedures/{procedureId}`

### `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules`

- `create(agentId:_:_:)`: `POST /v1/reception/customer-facing-agents/{agentId}/rules`
- `replace(agentId:ruleId:_:_:)`: `PUT /v1/reception/customer-facing-agents/{agentId}/rules/{ruleId}`
- `delete(agentId:ruleId:_:)`: `DELETE /v1/reception/customer-facing-agents/{agentId}/rules/{ruleId}`

### `ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules`

- `create(agentId:_:_:)`: `POST /v1/reception/customer-facing-agents/{agentId}/transfer-rules`
- `replace(agentId:ruleId:_:_:)`: `PUT /v1/reception/customer-facing-agents/{agentId}/transfer-rules/{ruleId}`
- `delete(agentId:ruleId:_:)`: `DELETE /v1/reception/customer-facing-agents/{agentId}/transfer-rules/{ruleId}`

### `ElevenLabsContracts5.V1.Reception.Holidays`

- `list(_:_:)`: `GET /v1/reception/holidays`
- `create(_:_:)`: `POST /v1/reception/holidays`
- `get(holidayId:_:)`: `GET /v1/reception/holidays/{holidayId}`
- `replace(holidayId:_:_:)`: `PUT /v1/reception/holidays/{holidayId}`
- `delete(holidayId:_:)`: `DELETE /v1/reception/holidays/{holidayId}`

### `ElevenLabsContracts5.V1.Reception.KnowledgeSources`

- `list(_:)`: `GET /v1/reception/knowledge-sources`
- `create(_:_:)`: `POST /v1/reception/knowledge-sources`
- `get(sourceId:_:)`: `GET /v1/reception/knowledge-sources/{sourceId}`
- `delete(sourceId:_:)`: `DELETE /v1/reception/knowledge-sources/{sourceId}`

### `ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls`

- `create(_:_:)`: `POST /v1/reception/knowledge-sources/urls`

### `ElevenLabsContracts5.V1.Reception.Locations`

- `list(_:)`: `GET /v1/reception/locations`
- `create(_:_:)`: `POST /v1/reception/locations`
- `get(locationId:_:)`: `GET /v1/reception/locations/{locationId}`
- `replace(locationId:_:_:)`: `PUT /v1/reception/locations/{locationId}`
- `delete(locationId:_:)`: `DELETE /v1/reception/locations/{locationId}`

### `ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments`

- `list(_:)`: `GET /v1/reception/phone-numbers/assignments`
- `create(_:_:)`: `POST /v1/reception/phone-numbers/assignments`
- `update(phoneAssignmentId:_:_:)`: `PATCH /v1/reception/phone-numbers/assignments/{phoneAssignmentId}`
- `delete(phoneAssignmentId:_:)`: `DELETE /v1/reception/phone-numbers/assignments/{phoneAssignmentId}`

### `ElevenLabsContracts5.V1.Reception.Products`

- `list(_:_:)`: `GET /v1/reception/products`
- `create(_:_:)`: `POST /v1/reception/products`
- `get(productId:_:)`: `GET /v1/reception/products/{productId}`
- `replace(productId:_:_:)`: `PUT /v1/reception/products/{productId}`
- `delete(productId:_:)`: `DELETE /v1/reception/products/{productId}`

### `ElevenLabsContracts5.V1.Reception.Products.Stock`

- `update(productId:_:_:)`: `PATCH /v1/reception/products/{productId}/stock`

### `ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust`

- `create(productId:_:_:)`: `POST /v1/reception/products/{productId}/stock/adjust`

### `ElevenLabsContracts5.V1.Reception.PronunciationRules`

- `get(_:)`: `GET /v1/reception/pronunciation-rules`
- `replace(_:_:)`: `PUT /v1/reception/pronunciation-rules`

### `ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices`

- `list(_:)`: `GET /v1/reception/reseller/billing/invoices`
- `get(invoiceId:)`: `GET /v1/reception/reseller/billing/invoices/{invoiceId}`

### `ElevenLabsContracts5.V1.Reception.Reseller.Billing.Upcoming`

- `list()`: `GET /v1/reception/reseller/billing/upcoming`

### `ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations`

- `list(_:)`: `GET /v1/reception/reseller/bulk-operations`
- `create(_:)`: `POST /v1/reception/reseller/bulk-operations`
- `get(batchId:)`: `GET /v1/reception/reseller/bulk-operations/{batchId}`

### `ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding`

- `get()`: `GET /v1/reception/reseller/email-branding`
- `replace(_:)`: `PUT /v1/reception/reseller/email-branding`

### `ElevenLabsContracts5.V1.Reception.Reseller.TierLadder`

- `list()`: `GET /v1/reception/reseller/tier-ladder`

### `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail`

- `get(_:)`: `GET /v1/reception/reseller/welcome-email`
- `replace(_:_:)`: `PUT /v1/reception/reseller/welcome-email`

### `ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset`

- `create(_:)`: `POST /v1/reception/reseller/welcome-email/reset`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces`

- `list(_:)`: `GET /v1/reception/reseller/workspaces`
- `create(_:)`: `POST /v1/reception/reseller/workspaces`
- `update(workspaceId:_:)`: `PATCH /v1/reception/reseller/workspaces/{workspaceId}`
- `delete(workspaceId:)`: `DELETE /v1/reception/reseller/workspaces/{workspaceId}`
- `completeOnboarding(workspaceId:)`: `POST /v1/reception/reseller/workspaces/{workspaceId}/complete-onboarding`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods`

- `list(_:)`: `GET /v1/reception/reseller/workspaces/billing-periods`
- `get(workspaceId:_:)`: `GET /v1/reception/reseller/workspaces/{workspaceId}/billing-periods`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription`

- `create(workspaceId:_:)`: `POST /v1/reception/reseller/workspaces/{workspaceId}/subscription`
- `update(workspaceId:_:)`: `PATCH /v1/reception/reseller/workspaces/{workspaceId}/subscription`
- `delete(workspaceId:)`: `DELETE /v1/reception/reseller/workspaces/{workspaceId}/subscription`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.CancelDowngrade`

- `create(workspaceId:)`: `POST /v1/reception/reseller/workspaces/{workspaceId}/subscription/cancel-downgrade`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Restore`

- `create(workspaceId:)`: `POST /v1/reception/reseller/workspaces/{workspaceId}/subscription/restore`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team`

- `get(workspaceId:)`: `GET /v1/reception/reseller/workspaces/{workspaceId}/team`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites`

- `create(workspaceId:_:)`: `POST /v1/reception/reseller/workspaces/{workspaceId}/team/invites`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend`

- `create(workspaceId:_:)`: `POST /v1/reception/reseller/workspaces/{workspaceId}/team/invites/resend`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke`

- `create(workspaceId:_:)`: `POST /v1/reception/reseller/workspaces/{workspaceId}/team/invites/revoke`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Members`

- `delete(workspaceId:userId:)`: `DELETE /v1/reception/reseller/workspaces/{workspaceId}/team/members/{userId}`

### `ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage`

- `list(_:)`: `GET /v1/reception/reseller/workspaces/usage`
- `get(workspaceId:_:)`: `GET /v1/reception/reseller/workspaces/{workspaceId}/usage`

### `ElevenLabsContracts5.V1.Reception.Services`

- `list(_:_:)`: `GET /v1/reception/services`
- `create(_:_:)`: `POST /v1/reception/services`
- `get(serviceId:_:)`: `GET /v1/reception/services/{serviceId}`
- `replace(serviceId:_:_:)`: `PUT /v1/reception/services/{serviceId}`
- `delete(serviceId:_:)`: `DELETE /v1/reception/services/{serviceId}`
- `confirmUpdate(serviceId:_:_:_:)`: `POST /v1/reception/services/{serviceId}/confirm-update`

### `ElevenLabsContracts5.V1.Reception.Staff`

- `list(_:)`: `GET /v1/reception/staff`
- `create(_:_:)`: `POST /v1/reception/staff`
- `get(staffId:_:)`: `GET /v1/reception/staff/{staffId}`
- `replace(staffId:_:_:)`: `PUT /v1/reception/staff/{staffId}`
- `delete(staffId:_:)`: `DELETE /v1/reception/staff/{staffId}`

### `ElevenLabsContracts5.V1.Reception.Team.Invites`

- `list(_:)`: `GET /v1/reception/team/invites`
- `create(_:_:)`: `POST /v1/reception/team/invites`
- `delete(_:_:)`: `DELETE /v1/reception/team/invites`

### `ElevenLabsContracts5.V1.Reception.Team.Members`

- `list(_:)`: `GET /v1/reception/team/members`
- `update(userId:_:_:)`: `PATCH /v1/reception/team/members/{userId}`
- `delete(userId:_:)`: `DELETE /v1/reception/team/members/{userId}`

## Laws

- `ElevenLabs.API.Laws.reads(_:)`

## Left out

- The WebSocket APIs (streaming speech input, live transcription, live conversations): ElevenLabs' OpenAPI description, from which this package is generated, has no address for them.
- Operations that only ElevenLabs' live description at api.elevenlabs.io has: that file states no licence.
- `POST /v1/convai/agents/{agent_id}/simulate-conversation/stream` gives no reply: the description states none, and ElevenLabs announced its removal on 31 October 2026.
- `POST /v1/music/detailed` gives the bytes of its two parts, JSON and audio, which the caller separates.

## Notice

`Tests/Fixtures/openapi.json` is [ElevenLabs' description of its API](https://github.com/elevenlabs/cli/blob/ccbc3ddf0b2face5d736d78b61de143a57a9c15a/cli/elevenlabs/openapi0.json), copied unchanged; it keeps its own [MIT licence](Tests/Fixtures/LICENSE), and our AGPL and commercial licence cover only what we add. The generated code under `Sources` is made from it, and `Tests/Fixtures/NOTICE.md` lists where it differs. This package is independent of ElevenLabs, which neither makes nor endorses it.

`swift run --traits Generator "ElevenLabs Generator" generate --description Tests/Fixtures/openapi.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
