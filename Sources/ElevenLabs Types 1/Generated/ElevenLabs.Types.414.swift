public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAudioOutputFormat: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.OpenAIAudioOutputFormat.TypeValue?

        public init(type: ElevenLabs.OpenAIAudioOutputFormat.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension ElevenLabs.OpenAIAudioOutputFormat.TypeValue {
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

extension ElevenLabs.OpenAIAudioOutputFormat {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audioPcm
        case audioPcmu
        case other(String)
    }
}
