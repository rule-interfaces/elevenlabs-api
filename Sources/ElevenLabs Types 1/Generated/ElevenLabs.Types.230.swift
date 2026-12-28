public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base64FileSource: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.Base64FileSource.TypeValue
        public var filename: String
        public var mediaType: ElevenLabs.Base64FileSource.MediaType
        public var data: String

        public init(filename: String, mediaType: ElevenLabs.Base64FileSource.MediaType, data: String) {
            self.filename = filename
            self.mediaType = mediaType
            self.data = data
            self.type = .base64
        }

        private init(type: ElevenLabs.Base64FileSource.TypeValue, filename: String, mediaType: ElevenLabs.Base64FileSource.MediaType, data: String) {
            self.type = type
            self.filename = filename
            self.mediaType = mediaType
            self.data = data
        }
    }
}

extension ElevenLabs.Base64FileSource.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.Base64FileSource.MediaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/png": .imagePng
            case "image/jpeg": .imageJpeg
            case "image/gif": .imageGif
            case "image/webp": .imageWebp
            case "application/pdf": .applicationPdf
            case "text/plain": .textPlain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imagePng: "image/png"
        case .imageJpeg: "image/jpeg"
        case .imageGif: "image/gif"
        case .imageWebp: "image/webp"
        case .applicationPdf: "application/pdf"
        case .textPlain: "text/plain"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.Base64FileSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64
    }
}

extension ElevenLabs.Base64FileSource {
    public enum MediaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imagePng
        case imageJpeg
        case imageGif
        case imageWebp
        case applicationPdf
        case textPlain
        case other(String)
    }
}
