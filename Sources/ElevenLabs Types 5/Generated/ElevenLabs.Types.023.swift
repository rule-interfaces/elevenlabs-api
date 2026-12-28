public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechToTextChunkResponseModel: Hashable, Sendable, JSON.Coded {
        public var languageCode: String
        public var languageProbability: Double
        public var text: String
        public var words: [ElevenLabs.SpeechToTextWordResponseModel]
        public var channelIndex: Int64?
        public var additionalFormats: [ElevenLabs.AdditionalFormatResponseModel?]?
        public var transcriptionId: String?
        public var entities: [ElevenLabs.DetectedEntity]?
        public var audioDurationSecs: Double?
        public var editedTranscript: ElevenLabs.SpeechToTextChunkResponseModel.EditedTranscript?
        public var speakerNames: [String: String]?

        public init(
            languageCode: String,
            languageProbability: Double,
            text: String,
            words: [ElevenLabs.SpeechToTextWordResponseModel],
            channelIndex: Int64? = nil,
            additionalFormats: [ElevenLabs.AdditionalFormatResponseModel?]? = nil,
            transcriptionId: String? = nil,
            entities: [ElevenLabs.DetectedEntity]? = nil,
            audioDurationSecs: Double? = nil,
            editedTranscript: ElevenLabs.SpeechToTextChunkResponseModel.EditedTranscript? = nil,
            speakerNames: [String: String]? = nil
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
        }
    }
}

extension ElevenLabs.SpeechToTextChunkResponseModel.EditedTranscript {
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

extension ElevenLabs.SpeechToTextChunkResponseModel {
    public enum EditedTranscript: Hashable, Sendable, JSON.Coded {
        indirect case editedTranscript(ElevenLabs.EditedTranscript)
        indirect case transcriptEditError(ElevenLabs.TranscriptEditError)
        case other(JSON)
    }
}
