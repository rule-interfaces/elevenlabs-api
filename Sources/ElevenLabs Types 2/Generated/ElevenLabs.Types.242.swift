import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptionOrderItemRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TranscriptionOrderItemRequest.Kind.transcription)
        public let kind: ElevenLabs.TranscriptionOrderItemRequest.Kind
        public var mediaIds: [String]
        public var sourceLanguage: String
        public var verbatim: Bool?
        public var instructions: String?

        public init(mediaIds: [String], sourceLanguage: String, verbatim: Bool? = nil, instructions: String? = nil) {
            self.mediaIds = mediaIds
            self.sourceLanguage = sourceLanguage
            self.verbatim = verbatim
            self.instructions = instructions
            self.kind = .transcription
        }

        private init(kind: ElevenLabs.TranscriptionOrderItemRequest.Kind, mediaIds: [String], sourceLanguage: String, verbatim: Bool?, instructions: String?) {
            self.kind = kind
            self.mediaIds = mediaIds
            self.sourceLanguage = sourceLanguage
            self.verbatim = verbatim
            self.instructions = instructions
        }
    }
}

extension ElevenLabs.TranscriptionOrderItemRequest.Kind {
    public var description: String { rawValue }
}

extension ElevenLabs.TranscriptionOrderItemRequest {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcription
    }
}
