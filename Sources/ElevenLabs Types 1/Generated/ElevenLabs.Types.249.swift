import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptToolCallMCPDetails: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails.TypeValue.mcp)
        public let type: ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails.TypeValue
        public var mcpServerId: String
        public var mcpServerName: String
        public var integrationType: String
        public var approvalPolicy: String
        public var parameters: [String: String]?
        public var requiresApproval: Bool?
        public var mcpToolName: String?
        public var mcpToolDescription: String?

        public init(
            mcpServerId: String,
            mcpServerName: String,
            integrationType: String,
            approvalPolicy: String,
            parameters: [String: String]? = nil,
            requiresApproval: Bool? = nil,
            mcpToolName: String? = nil,
            mcpToolDescription: String? = nil
        ) {
            self.mcpServerId = mcpServerId
            self.mcpServerName = mcpServerName
            self.integrationType = integrationType
            self.approvalPolicy = approvalPolicy
            self.parameters = parameters
            self.requiresApproval = requiresApproval
            self.mcpToolName = mcpToolName
            self.mcpToolDescription = mcpToolDescription
            self.type = .mcp
        }

        private init(
            type: ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails.TypeValue,
            mcpServerId: String,
            mcpServerName: String,
            integrationType: String,
            approvalPolicy: String,
            parameters: [String: String]?,
            requiresApproval: Bool?,
            mcpToolName: String?,
            mcpToolDescription: String?
        ) {
            self.type = type
            self.mcpServerId = mcpServerId
            self.mcpServerName = mcpServerName
            self.integrationType = integrationType
            self.approvalPolicy = approvalPolicy
            self.parameters = parameters
            self.requiresApproval = requiresApproval
            self.mcpToolName = mcpToolName
            self.mcpToolDescription = mcpToolDescription
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}
