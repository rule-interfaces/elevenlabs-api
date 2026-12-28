public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTransferOutput: Hashable, Sendable, JSON.Coded {
        public var condition: String
        public var agentId: String?
        public var branchId: String?
        public var nodeId: String?
        public var delayMs: Int64?
        public var transferMessage: String?
        public var enableTransferredAgentFirstMessage: Bool?
        public var isWorkflowNodeTransfer: Bool?
        public var preserveClientTtsOverrides: Bool?
        public var preserveVoiceSettings: Bool?

        public init(
            condition: String,
            agentId: String? = nil,
            branchId: String? = nil,
            nodeId: String? = nil,
            delayMs: Int64? = nil,
            transferMessage: String? = nil,
            enableTransferredAgentFirstMessage: Bool? = nil,
            isWorkflowNodeTransfer: Bool? = nil,
            preserveClientTtsOverrides: Bool? = nil,
            preserveVoiceSettings: Bool? = nil
        ) {
            self.condition = condition
            self.agentId = agentId
            self.branchId = branchId
            self.nodeId = nodeId
            self.delayMs = delayMs
            self.transferMessage = transferMessage
            self.enableTransferredAgentFirstMessage = enableTransferredAgentFirstMessage
            self.isWorkflowNodeTransfer = isWorkflowNodeTransfer
            self.preserveClientTtsOverrides = preserveClientTtsOverrides
            self.preserveVoiceSettings = preserveVoiceSettings
        }
    }
}
