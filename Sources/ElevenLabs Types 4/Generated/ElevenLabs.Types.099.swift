public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gemini31FlashImageRequest: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public let modelId: ElevenLabs.Gemini31FlashImageRequest.ModelId
        public var webhook: ElevenLabs.WebhookTarget?
        public var images: [ElevenLabs.ImageReference]?
        public var aspectRatio: ElevenLabs.Gemini31FlashImageRequest.AspectRatio?
        public var resolution: ElevenLabs.Gemini31FlashImageRequest.Resolution?

        public init(
            prompt: String,
            webhook: ElevenLabs.WebhookTarget? = nil,
            images: [ElevenLabs.ImageReference]? = nil,
            aspectRatio: ElevenLabs.Gemini31FlashImageRequest.AspectRatio? = nil,
            resolution: ElevenLabs.Gemini31FlashImageRequest.Resolution? = nil
        ) {
            self.prompt = prompt
            self.webhook = webhook
            self.images = images
            self.aspectRatio = aspectRatio
            self.resolution = resolution
            self.modelId = .gemini31FlashImage
        }

        private init(
            prompt: String,
            modelId: ElevenLabs.Gemini31FlashImageRequest.ModelId,
            webhook: ElevenLabs.WebhookTarget?,
            images: [ElevenLabs.ImageReference]?,
            aspectRatio: ElevenLabs.Gemini31FlashImageRequest.AspectRatio?,
            resolution: ElevenLabs.Gemini31FlashImageRequest.Resolution?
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

extension ElevenLabs.Gemini31FlashImageRequest.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.Gemini31FlashImageRequest.AspectRatio {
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
            case "1:4": ._14
            case "4:1": ._41
            case "1:8": ._18
            case "8:1": ._81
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
        case ._14: "1:4"
        case ._41: "4:1"
        case ._18: "1:8"
        case ._81: "8:1"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.Gemini31FlashImageRequest.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "512": ._512
            case "1K": ._1K
            case "2K": ._2K
            case "4K": ._4K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._512: "512"
        case ._1K: "1K"
        case ._2K: "2K"
        case ._4K: "4K"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.Gemini31FlashImageRequest {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gemini31FlashImage = "gemini-3.1-flash-image"
    }
}

extension ElevenLabs.Gemini31FlashImageRequest {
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
        case _14
        case _41
        case _18
        case _81
        case other(String)
    }
}

extension ElevenLabs.Gemini31FlashImageRequest {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _512
        case _1K
        case _2K
        case _4K
        case other(String)
    }
}
