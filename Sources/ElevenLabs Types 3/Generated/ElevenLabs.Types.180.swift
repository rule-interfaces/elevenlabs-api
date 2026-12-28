public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationConfigWorkflowOverrideOutput: Hashable, Sendable, JSON.Coded {
        public var textOnly: Bool?
        public var maxDurationSeconds: Int64?
        public var clientEvents: [ElevenLabs.ConversationConfigWorkflowOverrideOutput.ClientEvents]?
        public var fileInput: ElevenLabs.FileInputConfigWorkflowOverride?
        public var monitoringEnabled: Bool?
        public var monitoringEvents: [ElevenLabs.ConversationConfigWorkflowOverrideOutput.MonitoringEvents]?
        public var dtmfInputSettings: ElevenLabs.DTMFInputConfig?
        public var backgroundSound: ElevenLabs.BackgroundSoundConfigWorkflowOverride?
        public var sourceAttribution: Bool?

        public init(
            textOnly: Bool? = nil,
            maxDurationSeconds: Int64? = nil,
            clientEvents: [ElevenLabs.ConversationConfigWorkflowOverrideOutput.ClientEvents]? = nil,
            fileInput: ElevenLabs.FileInputConfigWorkflowOverride? = nil,
            monitoringEnabled: Bool? = nil,
            monitoringEvents: [ElevenLabs.ConversationConfigWorkflowOverrideOutput.MonitoringEvents]? = nil,
            dtmfInputSettings: ElevenLabs.DTMFInputConfig? = nil,
            backgroundSound: ElevenLabs.BackgroundSoundConfigWorkflowOverride? = nil,
            sourceAttribution: Bool? = nil
        ) {
            self.textOnly = textOnly
            self.maxDurationSeconds = maxDurationSeconds
            self.clientEvents = clientEvents
            self.fileInput = fileInput
            self.monitoringEnabled = monitoringEnabled
            self.monitoringEvents = monitoringEvents
            self.dtmfInputSettings = dtmfInputSettings
            self.backgroundSound = backgroundSound
            self.sourceAttribution = sourceAttribution
        }
    }
}

extension ElevenLabs.ConversationConfigWorkflowOverrideOutput.ClientEvents {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation_initiation_metadata": .conversationInitiationMetadata
            case "asr_initiation_metadata": .asrInitiationMetadata
            case "ping": .ping
            case "audio": .audio
            case "interruption": .interruption
            case "user_transcript": .userTranscript
            case "tentative_user_transcript": .tentativeUserTranscript
            case "agent_response": .agentResponse
            case "agent_response_correction": .agentResponseCorrection
            case "client_tool_call": .clientToolCall
            case "mcp_tool_call": .mcpToolCall
            case "mcp_connection_status": .mcpConnectionStatus
            case "agent_tool_request": .agentToolRequest
            case "agent_tool_response": .agentToolResponse
            case "agent_tool_response_full_payload": .agentToolResponseFullPayload
            case "agent_response_metadata": .agentResponseMetadata
            case "vad_score": .vadScore
            case "agent_chat_response_part": .agentChatResponsePart
            case "client_error": .clientError
            case "guardrail_triggered": .guardrailTriggered
            case "dtmf_request": .dtmfRequest
            case "agent_response_complete": .agentResponseComplete
            case "context_usage": .contextUsage
            case "agent_speaker": .agentSpeaker
            case "internal_turn_probability": .internalTurnProbability
            case "internal_tentative_agent_response": .internalTentativeAgentResponse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversationInitiationMetadata: "conversation_initiation_metadata"
        case .asrInitiationMetadata: "asr_initiation_metadata"
        case .ping: "ping"
        case .audio: "audio"
        case .interruption: "interruption"
        case .userTranscript: "user_transcript"
        case .tentativeUserTranscript: "tentative_user_transcript"
        case .agentResponse: "agent_response"
        case .agentResponseCorrection: "agent_response_correction"
        case .clientToolCall: "client_tool_call"
        case .mcpToolCall: "mcp_tool_call"
        case .mcpConnectionStatus: "mcp_connection_status"
        case .agentToolRequest: "agent_tool_request"
        case .agentToolResponse: "agent_tool_response"
        case .agentToolResponseFullPayload: "agent_tool_response_full_payload"
        case .agentResponseMetadata: "agent_response_metadata"
        case .vadScore: "vad_score"
        case .agentChatResponsePart: "agent_chat_response_part"
        case .clientError: "client_error"
        case .guardrailTriggered: "guardrail_triggered"
        case .dtmfRequest: "dtmf_request"
        case .agentResponseComplete: "agent_response_complete"
        case .contextUsage: "context_usage"
        case .agentSpeaker: "agent_speaker"
        case .internalTurnProbability: "internal_turn_probability"
        case .internalTentativeAgentResponse: "internal_tentative_agent_response"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationConfigWorkflowOverrideOutput.MonitoringEvents {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation_initiation_metadata": .conversationInitiationMetadata
            case "asr_initiation_metadata": .asrInitiationMetadata
            case "ping": .ping
            case "audio": .audio
            case "interruption": .interruption
            case "user_transcript": .userTranscript
            case "tentative_user_transcript": .tentativeUserTranscript
            case "agent_response": .agentResponse
            case "agent_response_correction": .agentResponseCorrection
            case "client_tool_call": .clientToolCall
            case "mcp_tool_call": .mcpToolCall
            case "mcp_connection_status": .mcpConnectionStatus
            case "agent_tool_request": .agentToolRequest
            case "agent_tool_response": .agentToolResponse
            case "agent_tool_response_full_payload": .agentToolResponseFullPayload
            case "agent_response_metadata": .agentResponseMetadata
            case "vad_score": .vadScore
            case "agent_chat_response_part": .agentChatResponsePart
            case "client_error": .clientError
            case "guardrail_triggered": .guardrailTriggered
            case "dtmf_request": .dtmfRequest
            case "agent_response_complete": .agentResponseComplete
            case "context_usage": .contextUsage
            case "agent_speaker": .agentSpeaker
            case "internal_turn_probability": .internalTurnProbability
            case "internal_tentative_agent_response": .internalTentativeAgentResponse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversationInitiationMetadata: "conversation_initiation_metadata"
        case .asrInitiationMetadata: "asr_initiation_metadata"
        case .ping: "ping"
        case .audio: "audio"
        case .interruption: "interruption"
        case .userTranscript: "user_transcript"
        case .tentativeUserTranscript: "tentative_user_transcript"
        case .agentResponse: "agent_response"
        case .agentResponseCorrection: "agent_response_correction"
        case .clientToolCall: "client_tool_call"
        case .mcpToolCall: "mcp_tool_call"
        case .mcpConnectionStatus: "mcp_connection_status"
        case .agentToolRequest: "agent_tool_request"
        case .agentToolResponse: "agent_tool_response"
        case .agentToolResponseFullPayload: "agent_tool_response_full_payload"
        case .agentResponseMetadata: "agent_response_metadata"
        case .vadScore: "vad_score"
        case .agentChatResponsePart: "agent_chat_response_part"
        case .clientError: "client_error"
        case .guardrailTriggered: "guardrail_triggered"
        case .dtmfRequest: "dtmf_request"
        case .agentResponseComplete: "agent_response_complete"
        case .contextUsage: "context_usage"
        case .agentSpeaker: "agent_speaker"
        case .internalTurnProbability: "internal_turn_probability"
        case .internalTentativeAgentResponse: "internal_tentative_agent_response"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationConfigWorkflowOverrideOutput {
    public enum ClientEvents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversationInitiationMetadata
        case asrInitiationMetadata
        case ping
        case audio
        case interruption
        case userTranscript
        case tentativeUserTranscript
        case agentResponse
        case agentResponseCorrection
        case clientToolCall
        case mcpToolCall
        case mcpConnectionStatus
        case agentToolRequest
        case agentToolResponse
        case agentToolResponseFullPayload
        case agentResponseMetadata
        case vadScore
        case agentChatResponsePart
        case clientError
        case guardrailTriggered
        case dtmfRequest
        case agentResponseComplete
        case contextUsage
        case agentSpeaker
        case internalTurnProbability
        case internalTentativeAgentResponse
        case other(String)
    }
}

extension ElevenLabs.ConversationConfigWorkflowOverrideOutput {
    public enum MonitoringEvents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversationInitiationMetadata
        case asrInitiationMetadata
        case ping
        case audio
        case interruption
        case userTranscript
        case tentativeUserTranscript
        case agentResponse
        case agentResponseCorrection
        case clientToolCall
        case mcpToolCall
        case mcpConnectionStatus
        case agentToolRequest
        case agentToolResponse
        case agentToolResponseFullPayload
        case agentResponseMetadata
        case vadScore
        case agentChatResponsePart
        case clientError
        case guardrailTriggered
        case dtmfRequest
        case agentResponseComplete
        case contextUsage
        case agentSpeaker
        case internalTurnProbability
        case internalTentativeAgentResponse
        case other(String)
    }
}
