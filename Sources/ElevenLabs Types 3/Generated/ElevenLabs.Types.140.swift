import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubtitleOrderItemRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SubtitleOrderItemRequest.Kind.subtitles)
        public let kind: ElevenLabs.SubtitleOrderItemRequest.Kind
        public var mediaIds: [String]
        public var sourceLanguage: String
        public var destinationLanguages: [String]
        public var cueOptions: ElevenLabs.CueOptionsRequest?
        public var sdh: Bool?
        public var instructions: String?

        public init(mediaIds: [String], sourceLanguage: String, destinationLanguages: [String], cueOptions: ElevenLabs.CueOptionsRequest? = nil, sdh: Bool? = nil, instructions: String? = nil) {
            self.mediaIds = mediaIds
            self.sourceLanguage = sourceLanguage
            self.destinationLanguages = destinationLanguages
            self.cueOptions = cueOptions
            self.sdh = sdh
            self.instructions = instructions
            self.kind = .subtitles
        }

        private init(
            kind: ElevenLabs.SubtitleOrderItemRequest.Kind,
            mediaIds: [String],
            sourceLanguage: String,
            destinationLanguages: [String],
            cueOptions: ElevenLabs.CueOptionsRequest?,
            sdh: Bool?,
            instructions: String?
        ) {
            self.kind = kind
            self.mediaIds = mediaIds
            self.sourceLanguage = sourceLanguage
            self.destinationLanguages = destinationLanguages
            self.cueOptions = cueOptions
            self.sdh = sdh
            self.instructions = instructions
        }
    }
}

extension ElevenLabs.SubtitleOrderItemRequest.Kind {
    public var description: String { rawValue }
}

extension ElevenLabs.SubtitleOrderItemRequest {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subtitles
    }
}
