public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMCPToolsResponseModel: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var tools: [ElevenLabs.Tool]
        public var toolApprovalStatuses: [ElevenLabs.MCPToolApprovalStatus]?
        public var errorMessage: String?

        public init(success: Bool, tools: [ElevenLabs.Tool], toolApprovalStatuses: [ElevenLabs.MCPToolApprovalStatus]? = nil, errorMessage: String? = nil) {
            self.success = success
            self.tools = tools
            self.toolApprovalStatuses = toolApprovalStatuses
            self.errorMessage = errorMessage
        }
    }
}
