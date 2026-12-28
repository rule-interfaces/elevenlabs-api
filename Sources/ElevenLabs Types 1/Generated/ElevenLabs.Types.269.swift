public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineBase64Reference: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.InlineBase64Reference.TypeValue
        public var contentBase64: String
        public var mimeType: ElevenLabs.InlineBase64Reference.MimeType

        public init(contentBase64: String, mimeType: ElevenLabs.InlineBase64Reference.MimeType) {
            self.contentBase64 = contentBase64
            self.mimeType = mimeType
            self.type = .inlineBase64
        }

        private init(type: ElevenLabs.InlineBase64Reference.TypeValue, contentBase64: String, mimeType: ElevenLabs.InlineBase64Reference.MimeType) {
            self.type = type
            self.contentBase64 = contentBase64
            self.mimeType = mimeType
        }
    }
}

extension ElevenLabs.InlineBase64Reference.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.InlineBase64Reference.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/jpeg": .imageJpeg
            case "image/png": .imagePng
            case "image/webp": .imageWebp
            case "image/heic": .imageHeic
            case "image/heif": .imageHeif
            case "audio/mpeg": .audioMpeg
            case "audio/wav": .audioWav
            case "video/mp4": .videoMp4
            case "video/quicktime": .videoQuicktime
            case "video/webm": .videoWebm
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
        case .audioMpeg: "audio/mpeg"
        case .audioWav: "audio/wav"
        case .videoMp4: "video/mp4"
        case .videoQuicktime: "video/quicktime"
        case .videoWebm: "video/webm"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.InlineBase64Reference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inlineBase64 = "inline_base64"
    }
}

extension ElevenLabs.InlineBase64Reference {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageJpeg
        case imagePng
        case imageWebp
        case imageHeic
        case imageHeif
        case audioMpeg
        case audioWav
        case videoMp4
        case videoQuicktime
        case videoWebm
        case other(String)
    }
}
