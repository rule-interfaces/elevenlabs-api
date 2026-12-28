public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gemini3ProImageRequest: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public let modelId: ElevenLabs.Gemini3ProImageRequest.ModelId
        public var webhook: ElevenLabs.WebhookTarget?
        public var images: [ElevenLabs.ImageReference]?
        public var aspectRatio: ElevenLabs.Gemini3ProImageRequest.AspectRatio?
        public var resolution: ElevenLabs.Gemini3ProImageRequest.Resolution?

        public init(
            prompt: String,
            webhook: ElevenLabs.WebhookTarget? = nil,
            images: [ElevenLabs.ImageReference]? = nil,
            aspectRatio: ElevenLabs.Gemini3ProImageRequest.AspectRatio? = nil,
            resolution: ElevenLabs.Gemini3ProImageRequest.Resolution? = nil
        ) {
            self.prompt = prompt
            self.webhook = webhook
            self.images = images
            self.aspectRatio = aspectRatio
            self.resolution = resolution
            self.modelId = .gemini3ProImage
        }

        private init(
            prompt: String,
            modelId: ElevenLabs.Gemini3ProImageRequest.ModelId,
            webhook: ElevenLabs.WebhookTarget?,
            images: [ElevenLabs.ImageReference]?,
            aspectRatio: ElevenLabs.Gemini3ProImageRequest.AspectRatio?,
            resolution: ElevenLabs.Gemini3ProImageRequest.Resolution?
        ) {
            self.prompt = prompt
            self.modelId = modelId
            self.webhook = webhook
            self.images = images
            self.aspectRatio = aspectRatio
            self.resolution = resolution
        }
    }
}

extension ElevenLabs.Gemini3ProImageRequest.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.Gemini3ProImageRequest.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "1:1": ._11
            case "2:3": ._23
            case "3:2": ._32
            case "3:4": ._34
            case "4:3": ._43
            case "4:5": ._45
            case "5:4": ._54
            case "9:16": ._916
            case "16:9": ._169
            case "21:9": ._219
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case ._11: "1:1"
        case ._23: "2:3"
        case ._32: "3:2"
        case ._34: "3:4"
        case ._43: "4:3"
        case ._45: "4:5"
        case ._54: "5:4"
        case ._916: "9:16"
        case ._169: "16:9"
        case ._219: "21:9"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.Gemini3ProImageRequest.Resolution {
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

extension ElevenLabs.Gemini3ProImageRequest {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gemini3ProImage = "gemini-3-pro-image"
    }
}

extension ElevenLabs.Gemini3ProImageRequest {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case _11
        case _23
        case _32
        case _34
        case _43
        case _45
        case _54
        case _916
        case _169
        case _219
        case other(String)
    }
}

extension ElevenLabs.Gemini3ProImageRequest {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1K
        case _2K
        case _4K
        case other(String)
    }
}
