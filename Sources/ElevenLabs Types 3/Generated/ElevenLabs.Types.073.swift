public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryAlignmentsResponseModel: Hashable, Sendable, JSON.Coded {
        public var alignment: ElevenLabs.HistoryAlignmentResponseModel
        public var normalizedAlignment: ElevenLabs.HistoryAlignmentResponseModel

        public init(alignment: ElevenLabs.HistoryAlignmentResponseModel, normalizedAlignment: ElevenLabs.HistoryAlignmentResponseModel) {
            self.alignment = alignment
            self.normalizedAlignment = normalizedAlignment
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeakerResponseModel: Hashable, Sendable, JSON.Coded {
        public var speakerId: String
        public var durationSecs: Double
        public var utterances: [ElevenLabs.UtteranceResponseModel]?

        public init(speakerId: String, durationSecs: Double, utterances: [ElevenLabs.UtteranceResponseModel]? = nil) {
            self.speakerId = speakerId
            self.durationSecs = durationSecs
            self.utterances = utterances
        }
    }
}
