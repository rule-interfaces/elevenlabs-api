public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStandaloneAgentNodeModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowStandaloneAgentNodeModelOutput.TypeValue
        public var position: ElevenLabs.PositionOutput
        public var edgeOrder: [String]
        public var delayMs: Int64
        public var enableTransferredAgentFirstMessage: Bool
        public var preserveClientTtsOverrides: Bool
        public var preserveVoiceSettings: Bool
        public var label: String?
        public var agentId: String?
        public var branchId: String?
        public var nodeId: String?
        public var transferMessage: String?

        public init(
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            delayMs: Int64,
            enableTransferredAgentFirstMessage: Bool,
            preserveClientTtsOverrides: Bool,
            preserveVoiceSettings: Bool,
            label: String? = nil,
            agentId: String? = nil,
            branchId: String? = nil,
            nodeId: String? = nil,
            transferMessage: String? = nil
        ) {
            self.position = position
            self.edgeOrder = edgeOrder
            self.delayMs = delayMs
            self.enableTransferredAgentFirstMessage = enableTransferredAgentFirstMessage
            self.preserveClientTtsOverrides = preserveClientTtsOverrides
            self.preserveVoiceSettings = preserveVoiceSettings
            self.label = label
            self.agentId = agentId
            self.branchId = branchId
            self.nodeId = nodeId
            self.transferMessage = transferMessage
            self.type = .standaloneAgent
        }

        private init(
            type: ElevenLabs.WorkflowStandaloneAgentNodeModelOutput.TypeValue,
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            delayMs: Int64,
            enableTransferredAgentFirstMessage: Bool,
            preserveClientTtsOverrides: Bool,
            preserveVoiceSettings: Bool,
            label: String?,
            agentId: String?,
            branchId: String?,
            nodeId: String?,
            transferMessage: String?
        ) {
            self.type = type
            self.position = position
            self.edgeOrder = edgeOrder
            self.delayMs = delayMs
            self.enableTransferredAgentFirstMessage = enableTransferredAgentFirstMessage
            self.preserveClientTtsOverrides = preserveClientTtsOverrides
            self.preserveVoiceSettings = preserveVoiceSettings
            self.label = label
            self.agentId = agentId
            self.branchId = branchId
            self.nodeId = nodeId
            self.transferMessage = transferMessage
        }
    }
}

extension ElevenLabs.WorkflowStandaloneAgentNodeModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowStandaloneAgentNodeModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standaloneAgent = "standalone_agent"
    }
}
