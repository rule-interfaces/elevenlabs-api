# elevenlabs-api

An unofficial interface for the ElevenLabs API. Not affiliated with or endorsed by ElevenLabs.

Use this package when a program makes speech, transcribes audio, dubs, or runs voice agents through the ElevenLabs API.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/elevenlabs-api", branch: "main")`
- `.product(name: "ElevenLabs", package: "elevenlabs-api")`
- `.product(name: "ElevenLabs HTTP Client", package: "elevenlabs-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "ElevenLabs Test Support", package: "elevenlabs-api")`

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
