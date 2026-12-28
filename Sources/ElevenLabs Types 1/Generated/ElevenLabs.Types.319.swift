public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineVideoReference: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.InlineVideoReference.TypeValue
        public var contentBase64: String
        public var mimeType: ElevenLabs.InlineVideoReference.MimeType

        public init(contentBase64: String, mimeType: ElevenLabs.InlineVideoReference.MimeType) {
            self.contentBase64 = contentBase64
            self.mimeType = mimeType
            self.type = .inlineBase64
        }

        private init(type: ElevenLabs.InlineVideoReference.TypeValue, contentBase64: String, mimeType: ElevenLabs.InlineVideoReference.MimeType) {
            self.type = type
            self.contentBase64 = contentBase64
            self.mimeType = mimeType
        }
    }
}

extension ElevenLabs.InlineVideoReference.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.InlineVideoReference.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "video/mp4": .videoMp4
            case "video/quicktime": .videoQuicktime
            case "video/webm": .videoWebm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .videoMp4: "video/mp4"
        case .videoQuicktime: "video/quicktime"
        case .videoWebm: "video/webm"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.InlineVideoReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inlineBase64 = "inline_base64"
    }
}

extension ElevenLabs.InlineVideoReference {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case videoMp4
        case videoQuicktime
        case videoWebm
        case other(String)
    }
}
