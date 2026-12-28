public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytedanceSeedream5LiteRequest: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public let modelId: ElevenLabs.BytedanceSeedream5LiteRequest.ModelId
        public var webhook: ElevenLabs.WebhookTarget?
        public var images: [ElevenLabs.ImageReference]?
        public var aspectRatio: ElevenLabs.BytedanceSeedream5LiteRequest.AspectRatio?
        public var seed: Int64?
        public var resolution: ElevenLabs.BytedanceSeedream5LiteRequest.Resolution?

        public init(
            prompt: String,
            webhook: ElevenLabs.WebhookTarget? = nil,
            images: [ElevenLabs.ImageReference]? = nil,
            aspectRatio: ElevenLabs.BytedanceSeedream5LiteRequest.AspectRatio? = nil,
            seed: Int64? = nil,
            resolution: ElevenLabs.BytedanceSeedream5LiteRequest.Resolution? = nil
        ) {
            self.prompt = prompt
            self.webhook = webhook
            self.images = images
            self.aspectRatio = aspectRatio
            self.seed = seed
            self.resolution = resolution
            self.modelId = .bytedanceSeedream5Lite
        }

        private init(
            prompt: String,
            modelId: ElevenLabs.BytedanceSeedream5LiteRequest.ModelId,
            webhook: ElevenLabs.WebhookTarget?,
            images: [ElevenLabs.ImageReference]?,
            aspectRatio: ElevenLabs.BytedanceSeedream5LiteRequest.AspectRatio?,
            seed: Int64?,
            resolution: ElevenLabs.BytedanceSeedream5LiteRequest.Resolution?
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

extension ElevenLabs.BytedanceSeedream5LiteRequest.AspectRatio {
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

extension ElevenLabs.BytedanceSeedream5LiteRequest.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.BytedanceSeedream5LiteRequest.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2K": ._2K
            case "3K": ._3K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2K: "2K"
        case ._3K: "3K"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BytedanceSeedream5LiteRequest {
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

extension ElevenLabs.BytedanceSeedream5LiteRequest {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bytedanceSeedream5Lite = "bytedance-seedream-5-lite"
    }
}

extension ElevenLabs.BytedanceSeedream5LiteRequest {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2K
        case _3K
        case other(String)
    }
}
