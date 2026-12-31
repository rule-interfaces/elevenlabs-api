public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.SpeechToText {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcripts: Transcripts.Interface, Sendable {
        public protocol Interface {
            func get(transcriptionId: String) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get
            func delete(transcriptionId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Transcripts: HTTP.Interface {}

extension ElevenLabsContracts4.V1.SpeechToText.Transcripts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/speech-to-text/transcripts"
        \.transcriptionId
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Transcripts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/speech-to-text/transcripts"
        \.transcriptionId
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Transcripts {
    public enum Reply {}
}

extension ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var languageCode: String?
        public var languageProbability: Double?
        public var text: String?
        public var words: [ElevenLabs.SpeechToTextWordResponseModel]?
        public var channelIndex: Int64?
        public var additionalFormats: [ElevenLabs.AdditionalFormatResponseModel?]?
        public var transcriptionId: String?
        public var entities: [ElevenLabs.DetectedEntity]?
        public var audioDurationSecs: ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get.AudioDurationSecs?
        public var editedTranscript: ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get.EditedTranscript?
        public var speakerNames: [String: String]?
        public var transcripts: [ElevenLabs.SpeechToTextChunkResponseModel]?

        public init(
            languageCode: String? = nil,
            languageProbability: Double? = nil,
            text: String? = nil,
            words: [ElevenLabs.SpeechToTextWordResponseModel]? = nil,
            channelIndex: Int64? = nil,
            additionalFormats: [ElevenLabs.AdditionalFormatResponseModel?]? = nil,
            transcriptionId: String? = nil,
            entities: [ElevenLabs.DetectedEntity]? = nil,
            audioDurationSecs: ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get.AudioDurationSecs? = nil,
            editedTranscript: ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get.EditedTranscript? = nil,
            speakerNames: [String: String]? = nil,
            transcripts: [ElevenLabs.SpeechToTextChunkResponseModel]? = nil
        ) {
            self.languageCode = languageCode
            self.languageProbability = languageProbability
            self.text = text
            self.words = words
            self.channelIndex = channelIndex
            self.additionalFormats = additionalFormats
            self.transcriptionId = transcriptionId
            self.entities = entities
            self.audioDurationSecs = audioDurationSecs
            self.editedTranscript = editedTranscript
            self.speakerNames = speakerNames
            self.transcripts = transcripts
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get.AudioDurationSecs {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .audioDurationSecs(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .any(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .audioDurationSecs(let value): try Double.coder.json(value)
                case .any(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get.EditedTranscript {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("error") && json["error_type"] == .string("edit_failed") {
                    return .transcriptEditError(try ElevenLabs.TranscriptEditError.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("transcript") { return .editedTranscript(try ElevenLabs.EditedTranscript.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .editedTranscript(let value): try ElevenLabs.EditedTranscript.coder.json(value)
                case .transcriptEditError(let value): try ElevenLabs.TranscriptEditError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get {
    public enum AudioDurationSecs: Hashable, Sendable, JSON.Coded {
        indirect case audioDurationSecs(Double)
        indirect case any(Double)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get {
    public enum EditedTranscript: Hashable, Sendable, JSON.Coded {
        indirect case editedTranscript(ElevenLabs.EditedTranscript)
        indirect case transcriptEditError(ElevenLabs.TranscriptEditError)
        case other(JSON)
    }
}
