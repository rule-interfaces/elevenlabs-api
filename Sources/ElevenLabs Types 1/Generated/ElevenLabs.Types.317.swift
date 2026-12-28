public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineImageReference: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.InlineImageReference.TypeValue
        public var contentBase64: String
        public var mimeType: ElevenLabs.InlineImageReference.MimeType

        public init(contentBase64: String, mimeType: ElevenLabs.InlineImageReference.MimeType) {
            self.contentBase64 = contentBase64
            self.mimeType = mimeType
            self.type = .inlineBase64
        }

        private init(type: ElevenLabs.InlineImageReference.TypeValue, contentBase64: String, mimeType: ElevenLabs.InlineImageReference.MimeType) {
            self.type = type
            self.contentBase64 = contentBase64
            self.mimeType = mimeType
        }
    }
}

extension ElevenLabs.InlineImageReference.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.InlineImageReference.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/jpeg": .imageJpeg
            case "image/png": .imagePng
            case "image/webp": .imageWebp
            case "image/heic": .imageHeic
            case "image/heif": .imageHeif
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageJpeg: "image/jpeg"
        case .imagePng: "image/png"
        case .imageWebp: "image/webp"
        case .imageHeic: "image/heic"
        case .imageHeif: "image/heif"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.InlineImageReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inlineBase64 = "inline_base64"
    }
}

extension ElevenLabs.InlineImageReference {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageJpeg
        case imagePng
        case imageWebp
        case imageHeic
        case imageHeif
        case other(String)
    }
}
