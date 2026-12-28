import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStandaloneAgentNodeModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowStandaloneAgentNodeModelInput.TypeValue.standaloneAgent)
        public let type: ElevenLabs.WorkflowStandaloneAgentNodeModelInput.TypeValue
        public var label: String?
        public var position: ElevenLabs.PositionInput?
        public var edgeOrder: [String]?
        public var agentId: String?
        public var branchId: String?
        public var nodeId: String?
        public var delayMs: Int64?
        public var transferMessage: String?
        public var enableTransferredAgentFirstMessage: Bool?
        public var preserveClientTtsOverrides: Bool?
        public var preserveVoiceSettings: Bool?

        public init(
            label: String? = nil,
            position: ElevenLabs.PositionInput? = nil,
            edgeOrder: [String]? = nil,
            agentId: String? = nil,
            branchId: String? = nil,
            nodeId: String? = nil,
            delayMs: Int64? = nil,
            transferMessage: String? = nil,
            enableTransferredAgentFirstMessage: Bool? = nil,
            preserveClientTtsOverrides: Bool? = nil,
            preserveVoiceSettings: Bool? = nil
        ) {
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.agentId = agentId
            self.branchId = branchId
            self.nodeId = nodeId
            self.delayMs = delayMs
            self.transferMessage = transferMessage
            self.enableTransferredAgentFirstMessage = enableTransferredAgentFirstMessage
            self.preserveClientTtsOverrides = preserveClientTtsOverrides
            self.preserveVoiceSettings = preserveVoiceSettings
            self.type = .standaloneAgent
        }

        private init(
            type: ElevenLabs.WorkflowStandaloneAgentNodeModelInput.TypeValue,
            label: String?,
            position: ElevenLabs.PositionInput?,
            edgeOrder: [String]?,
            agentId: String?,
            branchId: String?,
            nodeId: String?,
            delayMs: Int64?,
            transferMessage: String?,
            enableTransferredAgentFirstMessage: Bool?,
            preserveClientTtsOverrides: Bool?,
            preserveVoiceSettings: Bool?
        ) {
            self.type = type
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.agentId = agentId
            self.branchId = branchId
            self.nodeId = nodeId
            self.delayMs = delayMs
            self.transferMessage = transferMessage
            self.enableTransferredAgentFirstMessage = enableTransferredAgentFirstMessage
            self.preserveClientTtsOverrides = preserveClientTtsOverrides
            self.preserveVoiceSettings = preserveVoiceSettings
        }
    }
}

extension ElevenLabs.WorkflowStandaloneAgentNodeModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowStandaloneAgentNodeModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standaloneAgent = "standalone_agent"
    }
}
