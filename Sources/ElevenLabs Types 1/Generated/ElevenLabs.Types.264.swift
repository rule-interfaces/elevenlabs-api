import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubOrderItemRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DubOrderItemRequest.Kind.dub)
        public let kind: ElevenLabs.DubOrderItemRequest.Kind
        public var mediaId: String
        public var sourceLanguage: String
        public var destinationLanguages: [String]
        public var includeCaptions: Bool
        public var includeSourceCaptions: Bool
        public var instructions: String?
        public var captionsSdh: Bool?

        public init(
            mediaId: String,
            sourceLanguage: String,
            destinationLanguages: [String],
            includeCaptions: Bool,
            includeSourceCaptions: Bool,
            instructions: String? = nil,
            captionsSdh: Bool? = nil
        ) {
            self.mediaId = mediaId
            self.sourceLanguage = sourceLanguage
            self.destinationLanguages = destinationLanguages
            self.includeCaptions = includeCaptions
            self.includeSourceCaptions = includeSourceCaptions
            self.instructions = instructions
            self.captionsSdh = captionsSdh
            self.kind = .dub
        }

        private init(
            kind: ElevenLabs.DubOrderItemRequest.Kind,
            mediaId: String,
            sourceLanguage: String,
            destinationLanguages: [String],
            includeCaptions: Bool,
            includeSourceCaptions: Bool,
            instructions: String?,
            captionsSdh: Bool?
        ) {
            self.kind = kind
            self.mediaId = mediaId
            self.sourceLanguage = sourceLanguage
            self.destinationLanguages = destinationLanguages
            self.includeCaptions = includeCaptions
            self.includeSourceCaptions = includeSourceCaptions
            self.instructions = instructions
            self.captionsSdh = captionsSdh
        }
    }
}

extension ElevenLabs.DubOrderItemRequest.Kind {
    public var description: String { rawValue }
}

extension ElevenLabs.DubOrderItemRequest {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dub
    }
}
