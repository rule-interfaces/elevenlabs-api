public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatifyAurora2Request: Hashable, Sendable, JSON.Coded {
        public let modelId: ElevenLabs.CreatifyAurora2Request.ModelId
        public var image: ElevenLabs.ImageReference
        public var audio: ElevenLabs.AudioReference
        public var webhook: ElevenLabs.WebhookTarget?
        public var resolution: ElevenLabs.CreatifyAurora2Request.Resolution?

        public init(image: ElevenLabs.ImageReference, audio: ElevenLabs.AudioReference, webhook: ElevenLabs.WebhookTarget? = nil, resolution: ElevenLabs.CreatifyAurora2Request.Resolution? = nil) {
            self.image = image
            self.audio = audio
            self.webhook = webhook
            self.resolution = resolution
            self.modelId = .creatifyAurora2
        }

        private init(
            modelId: ElevenLabs.CreatifyAurora2Request.ModelId,
            image: ElevenLabs.ImageReference,
            audio: ElevenLabs.AudioReference,
            webhook: ElevenLabs.WebhookTarget?,
            resolution: ElevenLabs.CreatifyAurora2Request.Resolution?
        ) {
            self.modelId = modelId
            self.image = image
            self.audio = audio
            self.webhook = webhook
            self.resolution = resolution
        }
    }
}

extension ElevenLabs.CreatifyAurora2Request.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.CreatifyAurora2Request.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "480p": ._480P
            case "720p": ._720P
            case "1080p": ._1080P
            case "2K": ._2K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._480P: "480p"
        case ._720P: "720p"
        case ._1080P: "1080p"
        case ._2K: "2K"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CreatifyAurora2Request {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creatifyAurora2 = "creatify-aurora-2"
    }
}

extension ElevenLabs.CreatifyAurora2Request {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _480P
        case _720P
        case _1080P
        case _2K
        case other(String)
    }
}
