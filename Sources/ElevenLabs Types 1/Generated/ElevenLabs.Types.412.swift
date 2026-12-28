public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAudioInputFormat: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.OpenAIAudioInputFormat.TypeValue?
        public var rate: Int64?

        public init(type: ElevenLabs.OpenAIAudioInputFormat.TypeValue? = nil, rate: Int64? = nil) {
            self.type = type
            self.rate = rate
        }
    }
}

extension ElevenLabs.OpenAIAudioInputFormat.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio/pcm": .audioPcm
            case "audio/pcmu": .audioPcmu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audioPcm: "audio/pcm"
        case .audioPcmu: "audio/pcmu"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OpenAIAudioInputFormat {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audioPcm
        case audioPcmu
        case other(String)
    }
}
