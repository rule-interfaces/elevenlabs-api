import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptToolCallClientDetails: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails.TypeValue.client)
        public let type: ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails.TypeValue
        public var parameters: String

        public init(parameters: String) {
            self.parameters = parameters
            self.type = .client
        }

        private init(type: ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails.TypeValue, parameters: String) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}
