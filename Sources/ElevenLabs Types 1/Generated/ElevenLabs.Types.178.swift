public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingClipTask: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.PendingClipTask.TypeValue
        public var progress: Double?
        public var startedAtMs: Int64?
        public var updatedAtMs: Int64?
        public var metadata: JSON?

        public init(type: ElevenLabs.PendingClipTask.TypeValue, progress: Double? = nil, startedAtMs: Int64? = nil, updatedAtMs: Int64? = nil, metadata: JSON? = nil) {
            self.type = type
            self.progress = progress
            self.startedAtMs = startedAtMs
            self.updatedAtMs = updatedAtMs
            self.metadata = metadata
        }
    }
}

extension ElevenLabs.PendingClipTask.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preprocessing": .preprocessing
            case "speech_import": .speechImport
            case "dubbing": .dubbing
            case "video_to_music": .videoToMusic
            case "media_generation": .mediaGeneration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preprocessing: "preprocessing"
        case .speechImport: "speech_import"
        case .dubbing: "dubbing"
        case .videoToMusic: "video_to_music"
        case .mediaGeneration: "media_generation"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.PendingClipTask {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preprocessing
        case speechImport
        case dubbing
        case videoToMusic
        case mediaGeneration
        case other(String)
    }
}
