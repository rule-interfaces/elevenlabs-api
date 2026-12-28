public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSimulatedChatTestResponseModel: Hashable, Sendable, JSON.Coded {
        public var simulatedConversation: [ElevenLabs.ConversationHistoryTranscriptResponseModel]
        public var analysis: ElevenLabs.ConversationHistoryAnalysisCommonModel

        public init(simulatedConversation: [ElevenLabs.ConversationHistoryTranscriptResponseModel], analysis: ElevenLabs.ConversationHistoryAnalysisCommonModel) {
            self.simulatedConversation = simulatedConversation
            self.analysis = analysis
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompileProceduresResponseModel: Hashable, Sendable, JSON.Coded {
        public var workflow: ElevenLabs.AgentWorkflowResponseModel

        public init(workflow: ElevenLabs.AgentWorkflowResponseModel) {
            self.workflow = workflow
        }
    }
}
