public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Render: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: Int64
        public var status: ElevenLabs.Render.Status
        public var language: String?
        public var type: ElevenLabs.Render.TypeValue?
        public var mediaRef: ElevenLabs.DubbingMediaReference?

        public init(
            id: String,
            version: Int64,
            status: ElevenLabs.Render.Status,
            language: String? = nil,
            type: ElevenLabs.Render.TypeValue? = nil,
            mediaRef: ElevenLabs.DubbingMediaReference? = nil
        ) {
            self.id = id
            self.version = version
            self.status = status
            self.language = language
            self.type = type
            self.mediaRef = mediaRef
        }
    }
}

extension ElevenLabs.Render.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mp4": .mp4
            case "aac": .aac
            case "mp3": .mp3
            case "wav": .wav
            case "aaf": .aaf
            case "tracks_zip": .tracksZip
            case "clips_zip": .clipsZip
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp4: "mp4"
        case .aac: "aac"
        case .mp3: "mp3"
        case .wav: "wav"
        case .aaf: "aaf"
        case .tracksZip: "tracks_zip"
        case .clipsZip: "clips_zip"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.Render.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "processing": .processing
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .processing: "processing"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.Render {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp4
        case aac
        case mp3
        case wav
        case aaf
        case tracksZip
        case clipsZip
        case zip
        case other(String)
    }
}

extension ElevenLabs.Render {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case processing
        case failed
        case other(String)
    }
}
