public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatifyAuroraRequest: Hashable, Sendable, JSON.Coded {
        public let modelId: ElevenLabs.CreatifyAuroraRequest.ModelId
        public var image: ElevenLabs.ImageReference
        public var audio: ElevenLabs.AudioReference
        public var webhook: ElevenLabs.WebhookTarget?
        public var resolution: ElevenLabs.CreatifyAuroraRequest.Resolution?
        public var guidanceScale: Double?
        public var audioGuidanceScale: Double?

        public init(
            image: ElevenLabs.ImageReference,
            audio: ElevenLabs.AudioReference,
            webhook: ElevenLabs.WebhookTarget? = nil,
            resolution: ElevenLabs.CreatifyAuroraRequest.Resolution? = nil,
            guidanceScale: Double? = nil,
            audioGuidanceScale: Double? = nil
        ) {
            self.image = image
            self.audio = audio
            self.webhook = webhook
            self.resolution = resolution
            self.guidanceScale = guidanceScale
            self.audioGuidanceScale = audioGuidanceScale
            self.modelId = .creatifyAurora
        }

        private init(
            modelId: ElevenLabs.CreatifyAuroraRequest.ModelId,
            image: ElevenLabs.ImageReference,
            audio: ElevenLabs.AudioReference,
            webhook: ElevenLabs.WebhookTarget?,
            resolution: ElevenLabs.CreatifyAuroraRequest.Resolution?,
            guidanceScale: Double?,
            audioGuidanceScale: Double?
        ) {
            self.modelId = modelId
            self.image = image
            self.audio = audio
            self.webhook = webhook
            self.resolution = resolution
            self.guidanceScale = guidanceScale
            self.audioGuidanceScale = audioGuidanceScale
        }
    }
}

extension ElevenLabs.CreatifyAuroraRequest.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.CreatifyAuroraRequest.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "480p": ._480P
            case "720p": ._720P
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._480P: "480p"
        case ._720P: "720p"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CreatifyAuroraRequest {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creatifyAurora = "creatify-aurora"
    }
}

extension ElevenLabs.CreatifyAuroraRequest {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _480P
        case _720P
        case other(String)
    }
}
