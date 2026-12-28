public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Veo31FastRequest: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public let modelId: ElevenLabs.Veo31FastRequest.ModelId
        public var webhook: ElevenLabs.WebhookTarget?
        public var negativePrompt: String?
        public var seed: Int64?
        public var enhancePrompt: Bool?
        public var durationSecs: Int64?
        public var aspectRatio: ElevenLabs.Veo31FastRequest.AspectRatio?
        public var resolution: ElevenLabs.Veo31FastRequest.Resolution?
        public var generateAudio: Bool?
        public var startFrame: ElevenLabs.ImageReference?
        public var endFrame: ElevenLabs.ImageReference?
        public var images: [ElevenLabs.VeoImageReference]?

        public init(
            prompt: String,
            webhook: ElevenLabs.WebhookTarget? = nil,
            negativePrompt: String? = nil,
            seed: Int64? = nil,
            enhancePrompt: Bool? = nil,
            durationSecs: Int64? = nil,
            aspectRatio: ElevenLabs.Veo31FastRequest.AspectRatio? = nil,
            resolution: ElevenLabs.Veo31FastRequest.Resolution? = nil,
            generateAudio: Bool? = nil,
            startFrame: ElevenLabs.ImageReference? = nil,
            endFrame: ElevenLabs.ImageReference? = nil,
            images: [ElevenLabs.VeoImageReference]? = nil
        ) {
            self.prompt = prompt
            self.webhook = webhook
            self.negativePrompt = negativePrompt
            self.seed = seed
            self.enhancePrompt = enhancePrompt
            self.durationSecs = durationSecs
            self.aspectRatio = aspectRatio
            self.resolution = resolution
            self.generateAudio = generateAudio
            self.startFrame = startFrame
            self.endFrame = endFrame
            self.images = images
            self.modelId = .veo31FastGenerate001
        }

        private init(
            prompt: String,
            modelId: ElevenLabs.Veo31FastRequest.ModelId,
            webhook: ElevenLabs.WebhookTarget?,
            negativePrompt: String?,
            seed: Int64?,
            enhancePrompt: Bool?,
            durationSecs: Int64?,
            aspectRatio: ElevenLabs.Veo31FastRequest.AspectRatio?,
            resolution: ElevenLabs.Veo31FastRequest.Resolution?,
            generateAudio: Bool?,
            startFrame: ElevenLabs.ImageReference?,
            endFrame: ElevenLabs.ImageReference?,
            images: [ElevenLabs.VeoImageReference]?
        ) {
            self.prompt = prompt
            self.modelId = modelId
            self.webhook = webhook
            self.negativePrompt = negativePrompt
            self.seed = seed
            self.enhancePrompt = enhancePrompt
            self.durationSecs = durationSecs
            self.aspectRatio = aspectRatio
            self.resolution = resolution
            self.generateAudio = generateAudio
            self.startFrame = startFrame
            self.endFrame = endFrame
            self.images = images
        }
    }
}

extension ElevenLabs.Veo31FastRequest.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "16:9": ._169
            case "9:16": ._916
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._169: "16:9"
        case ._916: "9:16"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.Veo31FastRequest.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "720p": ._720P
            case "1080p": ._1080P
            case "4K": ._4K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._720P: "720p"
        case ._1080P: "1080p"
        case ._4K: "4K"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.Veo31FastRequest.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.Veo31FastRequest {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _169
        case _916
        case other(String)
    }
}

extension ElevenLabs.Veo31FastRequest {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _720P
        case _1080P
        case _4K
        case other(String)
    }
}

extension ElevenLabs.Veo31FastRequest {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case veo31FastGenerate001 = "veo-3.1-fast-generate-001"
    }
}
