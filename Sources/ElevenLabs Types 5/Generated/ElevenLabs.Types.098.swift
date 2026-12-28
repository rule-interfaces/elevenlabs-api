public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationInitiationClientDataConfigInput: Hashable, Sendable, JSON.Coded {
        public var conversationConfigOverride: ElevenLabs.ConversationConfigClientOverrideConfigInput?
        public var customLlmExtraBody: Bool?
        public var enableConversationInitiationClientDataFromWebhook: Bool?
        public var enableStartingWorkflowNodeIdFromClient: Bool?
        public var enableProcedureIdsFromClient: Bool?

        public init(
            conversationConfigOverride: ElevenLabs.ConversationConfigClientOverrideConfigInput? = nil,
            customLlmExtraBody: Bool? = nil,
            enableConversationInitiationClientDataFromWebhook: Bool? = nil,
            enableStartingWorkflowNodeIdFromClient: Bool? = nil,
            enableProcedureIdsFromClient: Bool? = nil
        ) {
            self.conversationConfigOverride = conversationConfigOverride
            self.customLlmExtraBody = customLlmExtraBody
            self.enableConversationInitiationClientDataFromWebhook = enableConversationInitiationClientDataFromWebhook
            self.enableStartingWorkflowNodeIdFromClient = enableStartingWorkflowNodeIdFromClient
            self.enableProcedureIdsFromClient = enableProcedureIdsFromClient
        }
    }
}
