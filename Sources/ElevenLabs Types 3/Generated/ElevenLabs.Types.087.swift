import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolCallClientEvent: Hashable, Sendable, JSON.Coded {
        public var mcpToolCall: ElevenLabs.MCPToolCallClientEvent.McpToolCall
        @Absent(ElevenLabs.MCPToolCallClientEvent.TypeValue.mcpToolCall)
        public let type: ElevenLabs.MCPToolCallClientEvent.TypeValue

        public init(mcpToolCall: ElevenLabs.MCPToolCallClientEvent.McpToolCall) {
            self.mcpToolCall = mcpToolCall
            self.type = .mcpToolCall
        }

        private init(mcpToolCall: ElevenLabs.MCPToolCallClientEvent.McpToolCall, type: ElevenLabs.MCPToolCallClientEvent.TypeValue) {
            self.mcpToolCall = mcpToolCall
            self.type = type
        }
    }
}

extension ElevenLabs.MCPToolCallClientEvent.McpToolCall {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["state"] == .string("success") { return .mcpToolCallClientEventSuccessData(try ElevenLabs.MCPToolCallClientEventSuccessData.coder.parse(json: json)) }
                if json.isObject && json["state"] == .string("failure") { return .mcpToolCallClientEventFailureData(try ElevenLabs.MCPToolCallClientEventFailureData.coder.parse(json: json)) }
                if json.isObject && json["state"] == .string("loading") { return .mcpToolCallClientEventLoadingData(try ElevenLabs.MCPToolCallClientEventLoadingData.coder.parse(json: json)) }
                if json.isObject && json["state"] == .string("awaiting_approval") {
                    return .mcpToolCallClientEventAwaitingApprovalData(try ElevenLabs.MCPToolCallClientEventAwaitingApprovalData.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mcpToolCallClientEventLoadingData(let value): try ElevenLabs.MCPToolCallClientEventLoadingData.coder.json(value)
                case .mcpToolCallClientEventAwaitingApprovalData(let value): try ElevenLabs.MCPToolCallClientEventAwaitingApprovalData.coder.json(value)
                case .mcpToolCallClientEventSuccessData(let value): try ElevenLabs.MCPToolCallClientEventSuccessData.coder.json(value)
                case .mcpToolCallClientEventFailureData(let value): try ElevenLabs.MCPToolCallClientEventFailureData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.MCPToolCallClientEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.MCPToolCallClientEvent {
    public enum McpToolCall: Hashable, Sendable, JSON.Coded {
        indirect case mcpToolCallClientEventLoadingData(ElevenLabs.MCPToolCallClientEventLoadingData)
        indirect case mcpToolCallClientEventAwaitingApprovalData(ElevenLabs.MCPToolCallClientEventAwaitingApprovalData)
        indirect case mcpToolCallClientEventSuccessData(ElevenLabs.MCPToolCallClientEventSuccessData)
        indirect case mcpToolCallClientEventFailureData(ElevenLabs.MCPToolCallClientEventFailureData)
        case other(JSON)
    }
}

extension ElevenLabs.MCPToolCallClientEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolCall = "mcp_tool_call"
    }
}
