public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GPTImage25SunburstRequest: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public let modelId: ElevenLabs.GPTImage25SunburstRequest.ModelId
        public var webhook: ElevenLabs.WebhookTarget?
        public var images: [ElevenLabs.ImageReference]?
        public var mask: ElevenLabs.ImageReference?
        public var quality: ElevenLabs.GPTImage25SunburstRequest.Quality?
        public var aspectRatio: ElevenLabs.GPTImage25SunburstRequest.AspectRatio?
        public var resolution: ElevenLabs.GPTImage25SunburstRequest.Resolution?
        public var background: ElevenLabs.GPTImage25SunburstRequest.Background?

        public init(
            prompt: String,
            webhook: ElevenLabs.WebhookTarget? = nil,
            images: [ElevenLabs.ImageReference]? = nil,
            mask: ElevenLabs.ImageReference? = nil,
            quality: ElevenLabs.GPTImage25SunburstRequest.Quality? = nil,
            aspectRatio: ElevenLabs.GPTImage25SunburstRequest.AspectRatio? = nil,
            resolution: ElevenLabs.GPTImage25SunburstRequest.Resolution? = nil,
            background: ElevenLabs.GPTImage25SunburstRequest.Background? = nil
        ) {
            self.prompt = prompt
            self.webhook = webhook
            self.images = images
            self.mask = mask
            self.quality = quality
            self.aspectRatio = aspectRatio
            self.resolution = resolution
            self.background = background
            self.modelId = .gptImage25Sunburst
        }

        private init(
            prompt: String,
            modelId: ElevenLabs.GPTImage25SunburstRequest.ModelId,
            webhook: ElevenLabs.WebhookTarget?,
            images: [ElevenLabs.ImageReference]?,
            mask: ElevenLabs.ImageReference?,
            quality: ElevenLabs.GPTImage25SunburstRequest.Quality?,
            aspectRatio: ElevenLabs.GPTImage25SunburstRequest.AspectRatio?,
            resolution: ElevenLabs.GPTImage25SunburstRequest.Resolution?,
            background: ElevenLabs.GPTImage25SunburstRequest.Background?
        ) {
            self.prompt = prompt
            self.modelId = modelId
            self.webhook = webhook
            self.images = images
            self.mask = mask
            self.quality = quality
            self.aspectRatio = aspectRatio
            self.resolution = resolution
            self.background = background
        }
    }
}

extension ElevenLabs.GPTImage25SunburstRequest.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GPTImage25SunburstRequest.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "1:1": ._11
            case "4:5": ._45
            case "5:4": ._54
            case "3:4": ._34
            case "4:3": ._43
            case "2:3": ._23
            case "3:2": ._32
            case "1:2": ._12
            case "2:1": ._21
            case "9:16": ._916
            case "16:9": ._169
            case "21:9": ._219
            case "1:3": ._13
            case "3:1": ._31
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case ._11: "1:1"
        case ._45: "4:5"
        case ._54: "5:4"
        case ._34: "3:4"
        case ._43: "4:3"
        case ._23: "2:3"
        case ._32: "3:2"
        case ._12: "1:2"
        case ._21: "2:1"
        case ._916: "9:16"
        case ._169: "16:9"
        case ._219: "21:9"
        case ._13: "1:3"
        case ._31: "3:1"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GPTImage25SunburstRequest.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1K": ._1K
            case "2K": ._2K
            case "4K": ._4K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1K: "1K"
        case ._2K: "2K"
        case ._4K: "4K"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GPTImage25SunburstRequest.Background {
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

extension ElevenLabs.GPTImage25SunburstRequest.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.GPTImage25SunburstRequest {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension ElevenLabs.GPTImage25SunburstRequest {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case _11
        case _45
        case _54
        case _34
        case _43
        case _23
        case _32
        case _12
        case _21
        case _916
        case _169
        case _219
        case _13
        case _31
        case other(String)
    }
}

extension ElevenLabs.GPTImage25SunburstRequest {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1K
        case _2K
        case _4K
        case other(String)
    }
}

extension ElevenLabs.GPTImage25SunburstRequest {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transparent
        case opaque
        case auto
        case other(String)
    }
}

extension ElevenLabs.GPTImage25SunburstRequest {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gptImage25Sunburst = "gpt-image-2.5-sunburst"
    }
}
