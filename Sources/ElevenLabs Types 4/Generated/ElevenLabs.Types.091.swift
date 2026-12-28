public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GPTImage15Request: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public let modelId: ElevenLabs.GPTImage15Request.ModelId
        public var webhook: ElevenLabs.WebhookTarget?
        public var images: [ElevenLabs.ImageReference]?
        public var mask: ElevenLabs.ImageReference?
        public var quality: ElevenLabs.GPTImage15Request.Quality?
        public var background: ElevenLabs.GPTImage15Request.Background?
        public var aspectRatio: ElevenLabs.GPTImage15Request.AspectRatio?

        public init(
            prompt: String,
            webhook: ElevenLabs.WebhookTarget? = nil,
            images: [ElevenLabs.ImageReference]? = nil,
            mask: ElevenLabs.ImageReference? = nil,
            quality: ElevenLabs.GPTImage15Request.Quality? = nil,
            background: ElevenLabs.GPTImage15Request.Background? = nil,
            aspectRatio: ElevenLabs.GPTImage15Request.AspectRatio? = nil
        ) {
            self.prompt = prompt
            self.webhook = webhook
            self.images = images
            self.mask = mask
            self.quality = quality
            self.background = background
            self.aspectRatio = aspectRatio
            self.modelId = .gptImage15
        }

        private init(
            prompt: String,
            modelId: ElevenLabs.GPTImage15Request.ModelId,
            webhook: ElevenLabs.WebhookTarget?,
            images: [ElevenLabs.ImageReference]?,
            mask: ElevenLabs.ImageReference?,
            quality: ElevenLabs.GPTImage15Request.Quality?,
            background: ElevenLabs.GPTImage15Request.Background?,
            aspectRatio: ElevenLabs.GPTImage15Request.AspectRatio?
        ) {
            self.prompt = prompt
            self.modelId = modelId
            self.webhook = webhook
            self.images = images
            self.mask = mask
            self.quality = quality
            self.background = background
            self.aspectRatio = aspectRatio
        }
    }
}

extension ElevenLabs.GPTImage15Request.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GPTImage15Request.Background {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "transparent": .transparent
            case "opaque": .opaque
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transparent: "transparent"
        case .opaque: "opaque"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GPTImage15Request.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1:1": ._11
            case "3:2": ._32
            case "2:3": ._23
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._11: "1:1"
        case ._32: "3:2"
        case ._23: "2:3"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GPTImage15Request.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.GPTImage15Request {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension ElevenLabs.GPTImage15Request {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transparent
        case opaque
        case auto
        case other(String)
    }
}

extension ElevenLabs.GPTImage15Request {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _11
        case _32
        case _23
        case other(String)
    }
}

extension ElevenLabs.GPTImage15Request {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gptImage15 = "gpt-image-1.5"
    }
}
