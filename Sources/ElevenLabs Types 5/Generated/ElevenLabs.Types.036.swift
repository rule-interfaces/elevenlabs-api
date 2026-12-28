public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamEnvelope: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var turnId: String
        public var createdAtUnixMs: Int64
        public var event: ElevenLabs.StreamEnvelope.Event

        public init(conversationId: String, turnId: String, createdAtUnixMs: Int64, event: ElevenLabs.StreamEnvelope.Event) {
            self.conversationId = conversationId
            self.turnId = turnId
            self.createdAtUnixMs = createdAtUnixMs
            self.event = event
        }
    }
}

extension ElevenLabs.StreamEnvelope.Event {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("stream_ended") { return .streamEndedEvent(try ElevenLabs.StreamEndedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent_chat_response_part") {
                    return .agentChatResponsePartClientEvent(try ElevenLabs.AgentChatResponsePartClientEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent_reasoning_response_part") {
                    return .agentReasoningResponsePartClientEvent(try ElevenLabs.AgentReasoningResponsePartClientEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent_response") { return .agentResponseClientEvent(try ElevenLabs.AgentResponseClientEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent_tool_request") { return .agentToolRequestStreamedEvent(try ElevenLabs.AgentToolRequestStreamedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent_tool_response") { return .agentToolResponseStreamedEvent(try ElevenLabs.AgentToolResponseStreamedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("client_tool_call") { return .clientToolCallEvent(try ElevenLabs.ClientToolCallEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("context_usage") { return .contextUsageClientEvent(try ElevenLabs.ContextUsageClientEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_tool_call") { return .mcpToolCallClientEvent(try ElevenLabs.MCPToolCallClientEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent_tool_response_full_payload") {
                    return .agentToolResponseFullPayloadStreamedEvent(try ElevenLabs.AgentToolResponseFullPayloadStreamedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent_response_metadata") {
                    return .agentResponseMetadataStreamedEvent(try ElevenLabs.AgentResponseMetadataStreamedEvent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .streamEndedEvent(let value): try ElevenLabs.StreamEndedEvent.coder.json(value)
                case .agentChatResponsePartClientEvent(let value): try ElevenLabs.AgentChatResponsePartClientEvent.coder.json(value)
                case .agentReasoningResponsePartClientEvent(let value): try ElevenLabs.AgentReasoningResponsePartClientEvent.coder.json(value)
                case .agentResponseClientEvent(let value): try ElevenLabs.AgentResponseClientEvent.coder.json(value)
                case .agentToolRequestStreamedEvent(let value): try ElevenLabs.AgentToolRequestStreamedEvent.coder.json(value)
                case .agentToolResponseStreamedEvent(let value): try ElevenLabs.AgentToolResponseStreamedEvent.coder.json(value)
                case .clientToolCallEvent(let value): try ElevenLabs.ClientToolCallEvent.coder.json(value)
                case .contextUsageClientEvent(let value): try ElevenLabs.ContextUsageClientEvent.coder.json(value)
                case .mcpToolCallClientEvent(let value): try ElevenLabs.MCPToolCallClientEvent.coder.json(value)
                case .agentToolResponseFullPayloadStreamedEvent(let value): try ElevenLabs.AgentToolResponseFullPayloadStreamedEvent.coder.json(value)
                case .agentResponseMetadataStreamedEvent(let value): try ElevenLabs.AgentResponseMetadataStreamedEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.StreamEnvelope {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case streamEndedEvent(ElevenLabs.StreamEndedEvent)
        indirect case agentChatResponsePartClientEvent(ElevenLabs.AgentChatResponsePartClientEvent)
        indirect case agentReasoningResponsePartClientEvent(ElevenLabs.AgentReasoningResponsePartClientEvent)
        indirect case agentResponseClientEvent(ElevenLabs.AgentResponseClientEvent)
        indirect case agentToolRequestStreamedEvent(ElevenLabs.AgentToolRequestStreamedEvent)
        indirect case agentToolResponseStreamedEvent(ElevenLabs.AgentToolResponseStreamedEvent)
        indirect case clientToolCallEvent(ElevenLabs.ClientToolCallEvent)
        indirect case contextUsageClientEvent(ElevenLabs.ContextUsageClientEvent)
        indirect case mcpToolCallClientEvent(ElevenLabs.MCPToolCallClientEvent)
        indirect case agentToolResponseFullPayloadStreamedEvent(ElevenLabs.AgentToolResponseFullPayloadStreamedEvent)
        indirect case agentResponseMetadataStreamedEvent(ElevenLabs.AgentResponseMetadataStreamedEvent)
        case other(JSON)
    }
}
