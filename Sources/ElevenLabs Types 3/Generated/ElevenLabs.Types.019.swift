public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechToTextWordResponseModel: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var type: ElevenLabs.SpeechToTextWordResponseModel.TypeValue
        public var logprob: Double
        public var start: Double?
        public var end: Double?
        public var speakerId: String?
        public var characters: [ElevenLabs.SpeechToTextCharacterResponseModel]?
        public var channelIndex: Int64?

        public init(
            text: String,
            type: ElevenLabs.SpeechToTextWordResponseModel.TypeValue,
            logprob: Double,
            start: Double? = nil,
            end: Double? = nil,
            speakerId: String? = nil,
            characters: [ElevenLabs.SpeechToTextCharacterResponseModel]? = nil,
            channelIndex: Int64? = nil
        ) {
            self.text = text
            self.type = type
            self.logprob = logprob
            self.start = start
            self.end = end
            self.speakerId = speakerId
            self.characters = characters
            self.channelIndex = channelIndex
        }
    }
}

extension ElevenLabs.SpeechToTextWordResponseModel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "word": .word
            case "spacing": .spacing
            case "audio_event": .audioEvent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .word: "word"
        case .spacing: "spacing"
        case .audioEvent: "audio_event"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SpeechToTextWordResponseModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case word
        case spacing
        case audioEvent
        case other(String)
    }
}
