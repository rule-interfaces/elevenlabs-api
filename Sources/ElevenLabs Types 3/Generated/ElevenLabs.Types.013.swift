public import Coder
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarVoicesForSpeakerResponse: Hashable, Sendable, JSON.Coded {
        public var voices: [ElevenLabs.SimilarVoice]

        public init(voices: [ElevenLabs.SimilarVoice]) {
            self.voices = voices
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var dubbingId: String
        public var name: String
        public var status: String
        public var targetLanguages: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var sourceLanguage: String?
        public var editable: Bool?
        public var mediaMetadata: ElevenLabs.DubbingMediaMetadata?
        public var error: String?

        public init(
            dubbingId: String,
            name: String,
            status: String,
            targetLanguages: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sourceLanguage: String? = nil,
            editable: Bool? = nil,
            mediaMetadata: ElevenLabs.DubbingMediaMetadata? = nil,
            error: String? = nil
        ) {
            self.dubbingId = dubbingId
            self.name = name
            self.status = status
            self.targetLanguages = targetLanguages
            self.createdAt = createdAt
            self.sourceLanguage = sourceLanguage
            self.editable = editable
            self.mediaMetadata = mediaMetadata
            self.error = error
        }
    }
}
