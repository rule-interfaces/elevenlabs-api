public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StudioClipLocator: Hashable, Sendable, JSON.Coded {
        public var projectId: String
        public var chapterId: String
        public var clipType: ElevenLabs.StudioClipLocator.ClipType
        public var clipId: String
        public var blockId: String?
        public var previewUrl: String?

        public init(projectId: String, chapterId: String, clipType: ElevenLabs.StudioClipLocator.ClipType, clipId: String, blockId: String? = nil, previewUrl: String? = nil) {
            self.projectId = projectId
            self.chapterId = chapterId
            self.clipType = clipType
            self.clipId = clipId
            self.blockId = blockId
            self.previewUrl = previewUrl
        }
    }
}

extension ElevenLabs.StudioClipLocator.ClipType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "video": .video
            case "image": .image
            case "external_audio": .externalAudio
            case "tts_node": .ttsNode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .video: "video"
        case .image: "image"
        case .externalAudio: "external_audio"
        case .ttsNode: "tts_node"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.StudioClipLocator {
    public enum ClipType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case video
        case image
        case externalAudio
        case ttsNode
        case other(String)
    }
}
