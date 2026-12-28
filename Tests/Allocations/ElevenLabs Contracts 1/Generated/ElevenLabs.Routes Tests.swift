#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ElevenLabs_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversation.Token.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversation.Token.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Exotel.OutboundCall.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Exotel.OutboundCall.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Create.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Create.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Create.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Summaries.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Summaries.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Widget.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Widget.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Link.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Link.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Create.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Create.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Run.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Run.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Issues.AssignableUsers.List.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Issues.AssignableUsers.List.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Issues.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Issues.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Issues.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Issues.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.AssignableUsers.List.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.AssignableUsers.List.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Topics.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Topics.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Get.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Get.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Compile.Create.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Compile.Create.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Get.route", expected: 5) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Get.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Update.route", expected: 5) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Update.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Delete.route", expected: 5) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Delete.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Update.route", expected: 5) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Update.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.List.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.List.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Create.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Create.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Delete.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Delete.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Update.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Merge.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Merge.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Rebase.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Rebase.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Branches.Revert.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Branches.Revert.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Versions.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Versions.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Deployments.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Deployments.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Deployments.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Deployments.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Drafts.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Drafts.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Drafts.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Drafts.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Reviews.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Reviews.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Comments.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Comments.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Merge.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Merge.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Facts.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Facts.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Entities.Delete.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Entities.Delete.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Create.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Update.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Avatar.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Avatar.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.Duplicate.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.Duplicate.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agents.RunTests.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agents.RunTests.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase.Size.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase.Size.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Create.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Update.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.Replace.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.Replace.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.AgentTesting.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.AgentTesting.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TestInvocations.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TestInvocations.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TestInvocations.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TestInvocations.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TestInvocations.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TestInvocations.Update.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TestInvocations.Cancel.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TestInvocations.Cancel.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TestInvocations.Resubmit.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TestInvocations.Resubmit.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Summary.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Summary.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.SipMessages.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.SipMessages.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Audio.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Audio.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Files.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Files.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Files.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Files.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Files.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Files.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.List.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.List.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.List.route", expected: 2) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.List.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Create.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Messages.Run.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Messages.Run.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Tags.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Tags.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Tags.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Tags.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Turns.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Turns.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Run.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Run.Create.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Create.route)
            }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Feedback.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Feedback.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Conversations.Stop.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Conversations.Stop.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Users.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Users.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Tags.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Tags.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Tags.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Tags.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Tags.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Tags.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Tags.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Tags.Update.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Tags.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Tags.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Issues.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Issues.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Issues.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Issues.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Issues.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Issues.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Issues.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Issues.Update.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Issues.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Issues.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Issues.Comments.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Issues.Comments.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Issues.Merge.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Issues.Merge.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.Issues.TurnComments.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.Issues.TurnComments.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TriageTickets.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TriageTickets.List.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TriageTickets.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TriageTickets.Create.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TriageTickets.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TriageTickets.Get.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TriageTickets.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TriageTickets.Update.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TriageTickets.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TriageTickets.Delete.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TriageTickets.Comments.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TriageTickets.Comments.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TriageTickets.Merge.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TriageTickets.Merge.route) }
            Self.record("ElevenLabsContracts1.V1.Convai.TriageTickets.TurnComments.route", expected: 3) { Benchmark.consume(ElevenLabsContracts1.V1.Convai.TriageTickets.TurnComments.route) }
        }
    }
#endif
