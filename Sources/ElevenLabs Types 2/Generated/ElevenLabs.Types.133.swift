import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentResponseMetadataStreamedEvent: Hashable, Sendable, JSON.Coded {
        public var agentResponseMetadataEvent: ElevenLabs.AgentResponseMetadataClientEventData
        @Absent(ElevenLabs.AgentResponseMetadataStreamedEvent.TypeValue.agentResponseMetadata)
        public let type: ElevenLabs.AgentResponseMetadataStreamedEvent.TypeValue

        public init(agentResponseMetadataEvent: ElevenLabs.AgentResponseMetadataClientEventData) {
            self.agentResponseMetadataEvent = agentResponseMetadataEvent
            self.type = .agentResponseMetadata
        }

        private init(agentResponseMetadataEvent: ElevenLabs.AgentResponseMetadataClientEventData, type: ElevenLabs.AgentResponseMetadataStreamedEvent.TypeValue) {
            self.agentResponseMetadataEvent = agentResponseMetadataEvent
            self.type = type
        }
    }
}

extension ElevenLabs.AgentResponseMetadataStreamedEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentResponseMetadataStreamedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentResponseMetadata = "agent_response_metadata"
    }
}
