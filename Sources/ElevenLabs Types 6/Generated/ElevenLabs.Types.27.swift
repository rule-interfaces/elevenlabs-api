public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var toolConfig: ElevenLabs.ToolResponseModel.ToolConfig
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public var usageStats: ElevenLabs.ToolUsageStatsResponseModel
        public var responseMocks: [ElevenLabs.ToolResponseMockConfigOutput]?

        public init(
            id: String,
            toolConfig: ElevenLabs.ToolResponseModel.ToolConfig,
            accessInfo: ElevenLabs.ResourceAccessInfo,
            usageStats: ElevenLabs.ToolUsageStatsResponseModel,
            responseMocks: [ElevenLabs.ToolResponseMockConfigOutput]? = nil
        ) {
            self.id = id
            self.toolConfig = toolConfig
            self.accessInfo = accessInfo
            self.usageStats = usageStats
            self.responseMocks = responseMocks
        }
    }
}

extension ElevenLabs.ToolResponseModel.ToolConfig {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp") { return .mcpToolConfigOutput(try ElevenLabs.MCPToolConfigOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("webhook") { return .webhookToolConfigOutput(try ElevenLabs.WebhookToolConfigOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("client") { return .clientToolConfigOutput(try ElevenLabs.ClientToolConfigOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("system") { return .systemToolConfigOutput(try ElevenLabs.SystemToolConfigOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .webhookToolConfigOutput(let value): try ElevenLabs.WebhookToolConfigOutput.coder.json(value)
                case .clientToolConfigOutput(let value): try ElevenLabs.ClientToolConfigOutput.coder.json(value)
                case .systemToolConfigOutput(let value): try ElevenLabs.SystemToolConfigOutput.coder.json(value)
                case .mcpToolConfigOutput(let value): try ElevenLabs.MCPToolConfigOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ToolResponseModel {
    public enum ToolConfig: Hashable, Sendable, JSON.Coded {
        indirect case webhookToolConfigOutput(ElevenLabs.WebhookToolConfigOutput)
        indirect case clientToolConfigOutput(ElevenLabs.ClientToolConfigOutput)
        indirect case systemToolConfigOutput(ElevenLabs.SystemToolConfigOutput)
        indirect case mcpToolConfigOutput(ElevenLabs.MCPToolConfigOutput)
        case other(JSON)
    }
}
