public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAudioInputConfigInput: Hashable, Sendable, JSON.Coded {
        public var format: ElevenLabs.OpenAIAudioInputFormat?
        public var transcription: ElevenLabs.OpenAIAudioInputTranscription?
        public var turnDetection: ElevenLabs.OpenAITurnDetection?
        public var pacing: ElevenLabs.OpenAIAudioInputConfigInput.Pacing?

        public init(
            format: ElevenLabs.OpenAIAudioInputFormat? = nil,
            transcription: ElevenLabs.OpenAIAudioInputTranscription? = nil,
            turnDetection: ElevenLabs.OpenAITurnDetection? = nil,
            pacing: ElevenLabs.OpenAIAudioInputConfigInput.Pacing? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.turnDetection = turnDetection
            self.pacing = pacing
        }
    }
}

extension ElevenLabs.OpenAIAudioInputConfigInput.Pacing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "realtime": .realtime
            case "bursty": .bursty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .realtime: "realtime"
        case .bursty: "bursty"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OpenAIAudioInputConfigInput {
    public enum Pacing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case realtime
        case bursty
        case other(String)
    }
}
