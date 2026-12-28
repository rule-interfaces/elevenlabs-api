public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvAIWebhooks: Hashable, Sendable, JSON.Coded {
        public var postCallWebhookId: String?
        public var events: [ElevenLabs.ConvAIWebhooks.Events]?
        public var transcriptFormat: ElevenLabs.ConvAIWebhooks.TranscriptFormat?
        public var includeEnvelope: Bool?
        public var excludeTranscript: Bool?
        public var litePayload: Bool?
        public var audioAsUrl: Bool?
        public var sendAudio: Bool?

        public init(
            postCallWebhookId: String? = nil,
            events: [ElevenLabs.ConvAIWebhooks.Events]? = nil,
            transcriptFormat: ElevenLabs.ConvAIWebhooks.TranscriptFormat? = nil,
            includeEnvelope: Bool? = nil,
            excludeTranscript: Bool? = nil,
            litePayload: Bool? = nil,
            audioAsUrl: Bool? = nil,
            sendAudio: Bool? = nil
        ) {
            self.postCallWebhookId = postCallWebhookId
            self.events = events
            self.transcriptFormat = transcriptFormat
            self.includeEnvelope = includeEnvelope
            self.excludeTranscript = excludeTranscript
            self.litePayload = litePayload
            self.audioAsUrl = audioAsUrl
            self.sendAudio = sendAudio
        }
    }
}

extension ElevenLabs.ConvAIWebhooks.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "transcript": .transcript
            case "audio": .audio
            case "call_initiation_failure": .callInitiationFailure
            case "answering_machine_detection": .answeringMachineDetection
            case "unredacted_transcript": .unredactedTranscript
            case "unredacted_audio": .unredactedAudio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transcript: "transcript"
        case .audio: "audio"
        case .callInitiationFailure: "call_initiation_failure"
        case .answeringMachineDetection: "answering_machine_detection"
        case .unredactedTranscript: "unredacted_transcript"
        case .unredactedAudio: "unredacted_audio"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConvAIWebhooks.TranscriptFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "opentelemetry": .opentelemetry
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .opentelemetry: "opentelemetry"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConvAIWebhooks {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transcript
        case audio
        case callInitiationFailure
        case answeringMachineDetection
        case unredactedTranscript
        case unredactedAudio
        case other(String)
    }
}

extension ElevenLabs.ConvAIWebhooks {
    public enum TranscriptFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case opentelemetry
        case other(String)
    }
}
