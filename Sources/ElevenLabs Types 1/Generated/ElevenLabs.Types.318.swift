public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineAudioReference: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.InlineAudioReference.TypeValue
        public var contentBase64: String
        public var mimeType: ElevenLabs.InlineAudioReference.MimeType

        public init(contentBase64: String, mimeType: ElevenLabs.InlineAudioReference.MimeType) {
            self.contentBase64 = contentBase64
            self.mimeType = mimeType
            self.type = .inlineBase64
        }

        private init(type: ElevenLabs.InlineAudioReference.TypeValue, contentBase64: String, mimeType: ElevenLabs.InlineAudioReference.MimeType) {
            self.type = type
            self.contentBase64 = contentBase64
            self.mimeType = mimeType
        }
    }
}

extension ElevenLabs.InlineAudioReference.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.InlineAudioReference.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio/mpeg": .audioMpeg
            case "audio/wav": .audioWav
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audioMpeg: "audio/mpeg"
        case .audioWav: "audio/wav"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.InlineAudioReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inlineBase64 = "inline_base64"
    }
}

extension ElevenLabs.InlineAudioReference {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audioMpeg
        case audioWav
        case other(String)
    }
}
