public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytedanceSeedream5ProRequest: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public let modelId: ElevenLabs.BytedanceSeedream5ProRequest.ModelId
        public var webhook: ElevenLabs.WebhookTarget?
        public var images: [ElevenLabs.ImageReference]?
        public var aspectRatio: ElevenLabs.BytedanceSeedream5ProRequest.AspectRatio?
        public var seed: Int64?
        public var resolution: ElevenLabs.BytedanceSeedream5ProRequest.Resolution?

        public init(
            prompt: String,
            webhook: ElevenLabs.WebhookTarget? = nil,
            images: [ElevenLabs.ImageReference]? = nil,
            aspectRatio: ElevenLabs.BytedanceSeedream5ProRequest.AspectRatio? = nil,
            seed: Int64? = nil,
            resolution: ElevenLabs.BytedanceSeedream5ProRequest.Resolution? = nil
        ) {
            self.prompt = prompt
            self.webhook = webhook
            self.images = images
            self.aspectRatio = aspectRatio
            self.seed = seed
            self.resolution = resolution
            self.modelId = .bytedanceSeedream5Pro
        }

        private init(
            prompt: String,
            modelId: ElevenLabs.BytedanceSeedream5ProRequest.ModelId,
            webhook: ElevenLabs.WebhookTarget?,
            images: [ElevenLabs.ImageReference]?,
            aspectRatio: ElevenLabs.BytedanceSeedream5ProRequest.AspectRatio?,
            seed: Int64?,
            resolution: ElevenLabs.BytedanceSeedream5ProRequest.Resolution?
        ) {
            self.prompt = prompt
            self.modelId = modelId
            self.webhook = webhook
            self.images = images
            self.aspectRatio = aspectRatio
            self.seed = seed
            self.resolution = resolution
        }
    }
}

extension ElevenLabs.BytedanceSeedream5ProRequest.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "1:1": ._11
            case "3:4": ._34
            case "16:9": ._169
            case "4:3": ._43
            case "9:16": ._916
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case ._11: "1:1"
        case ._34: "3:4"
        case ._169: "16:9"
        case ._43: "4:3"
        case ._916: "9:16"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BytedanceSeedream5ProRequest.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.BytedanceSeedream5ProRequest.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1K": ._1K
            case "2K": ._2K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1K: "1K"
        case ._2K: "2K"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BytedanceSeedream5ProRequest {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case _11
        case _34
        case _169
        case _43
        case _916
        case other(String)
    }
}

extension ElevenLabs.BytedanceSeedream5ProRequest {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bytedanceSeedream5Pro = "bytedance-seedream-5-pro"
    }
}

extension ElevenLabs.BytedanceSeedream5ProRequest {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1K
        case _2K
        case other(String)
    }
}
