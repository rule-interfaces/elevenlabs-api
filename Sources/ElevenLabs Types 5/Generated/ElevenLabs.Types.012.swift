public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTranscriptsResponseModel: Hashable, Sendable, JSON.Coded {
        public var transcriptFormat: ElevenLabs.DubbingTranscriptsResponseModel.TranscriptFormat
        public var srt: String?
        public var webvtt: String?
        public var json: ElevenLabs.DubbingTranscript?

        public init(transcriptFormat: ElevenLabs.DubbingTranscriptsResponseModel.TranscriptFormat, srt: String? = nil, webvtt: String? = nil, json: ElevenLabs.DubbingTranscript? = nil) {
            self.transcriptFormat = transcriptFormat
            self.srt = srt
            self.webvtt = webvtt
            self.json = json
        }
    }
}

extension ElevenLabs.DubbingTranscriptsResponseModel.TranscriptFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "srt": .srt
            case "webvtt": .webvtt
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .srt: "srt"
        case .webvtt: "webvtt"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.DubbingTranscriptsResponseModel {
    public enum TranscriptFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case srt
        case webvtt
        case json
        case other(String)
    }
}
