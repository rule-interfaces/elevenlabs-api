public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestFromConversationMetadataOutput: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var agentId: String
        public var branchId: String?
        public var workflowNodeId: String?
        public var originalAgentReply: [ElevenLabs.ConversationHistoryTranscriptCommonModelOutput]?

        public init(
            conversationId: String,
            agentId: String,
            branchId: String? = nil,
            workflowNodeId: String? = nil,
            originalAgentReply: [ElevenLabs.ConversationHistoryTranscriptCommonModelOutput]? = nil
        ) {
            self.conversationId = conversationId
            self.agentId = agentId
            self.branchId = branchId
            self.workflowNodeId = workflowNodeId
            self.originalAgentReply = originalAgentReply
        }
    }
}
