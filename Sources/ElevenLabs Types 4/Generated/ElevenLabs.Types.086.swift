public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytedanceSeedance2Request: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public let modelId: ElevenLabs.BytedanceSeedance2Request.ModelId
        public var webhook: ElevenLabs.WebhookTarget?
        public var aspectRatio: ElevenLabs.BytedanceSeedance2Request.AspectRatio?
        public var durationSecs: Int64?
        public var seed: Int64?
        public var generateAudio: Bool?
        public var startFrame: ElevenLabs.ImageReference?
        public var endFrame: ElevenLabs.ImageReference?
        public var images: [ElevenLabs.ImageReference]?
        public var videos: [ElevenLabs.VideoReference]?
        public var audios: [ElevenLabs.AudioReference]?
        public var resolution: ElevenLabs.BytedanceSeedance2Request.Resolution?

        public init(
            prompt: String,
            webhook: ElevenLabs.WebhookTarget? = nil,
            aspectRatio: ElevenLabs.BytedanceSeedance2Request.AspectRatio? = nil,
            durationSecs: Int64? = nil,
            seed: Int64? = nil,
            generateAudio: Bool? = nil,
            startFrame: ElevenLabs.ImageReference? = nil,
            endFrame: ElevenLabs.ImageReference? = nil,
            images: [ElevenLabs.ImageReference]? = nil,
            videos: [ElevenLabs.VideoReference]? = nil,
            audios: [ElevenLabs.AudioReference]? = nil,
            resolution: ElevenLabs.BytedanceSeedance2Request.Resolution? = nil
        ) {
            self.prompt = prompt
            self.webhook = webhook
            self.aspectRatio = aspectRatio
            self.durationSecs = durationSecs
            self.seed = seed
            self.generateAudio = generateAudio
            self.startFrame = startFrame
            self.endFrame = endFrame
            self.images = images
            self.videos = videos
            self.audios = audios
            self.resolution = resolution
            self.modelId = .bytedanceSeedanceV2
        }

        private init(
            prompt: String,
            modelId: ElevenLabs.BytedanceSeedance2Request.ModelId,
            webhook: ElevenLabs.WebhookTarget?,
            aspectRatio: ElevenLabs.BytedanceSeedance2Request.AspectRatio?,
            durationSecs: Int64?,
            seed: Int64?,
            generateAudio: Bool?,
            startFrame: ElevenLabs.ImageReference?,
            endFrame: ElevenLabs.ImageReference?,
            images: [ElevenLabs.ImageReference]?,
            videos: [ElevenLabs.VideoReference]?,
            audios: [ElevenLabs.AudioReference]?,
            resolution: ElevenLabs.BytedanceSeedance2Request.Resolution?
        ) {
            self.prompt = prompt
            self.modelId = modelId
            self.webhook = webhook
            self.aspectRatio = aspectRatio
            self.durationSecs = durationSecs
            self.seed = seed
            self.generateAudio = generateAudio
            self.startFrame = startFrame
            self.endFrame = endFrame
            self.images = images
            self.videos = videos
            self.audios = audios
            self.resolution = resolution
        }
    }
}

extension ElevenLabs.BytedanceSeedance2Request.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "21:9": ._219
            case "16:9": ._169
            case "4:3": ._43
            case "1:1": ._11
            case "3:4": ._34
            case "9:16": ._916
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case ._219: "21:9"
        case ._169: "16:9"
        case ._43: "4:3"
        case ._11: "1:1"
        case ._34: "3:4"
        case ._916: "9:16"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BytedanceSeedance2Request.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.BytedanceSeedance2Request.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "480p": ._480P
            case "720p": ._720P
            case "1080p": ._1080P
            case "4k": ._4K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._480P: "480p"
        case ._720P: "720p"
        case ._1080P: "1080p"
        case ._4K: "4k"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BytedanceSeedance2Request {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case _219
        case _169
        case _43
        case _11
        case _34
        case _916
        case other(String)
    }
}

extension ElevenLabs.BytedanceSeedance2Request {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bytedanceSeedanceV2 = "bytedance-seedance-v2"
    }
}

extension ElevenLabs.BytedanceSeedance2Request {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _480P
        case _720P
        case _1080P
        case _4K
        case other(String)
    }
}
