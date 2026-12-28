public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectCreationMetaResponseModel: Hashable, Sendable, JSON.Coded {
        public var creationProgress: Double
        public var status: ElevenLabs.ProjectCreationMetaResponseModel.Status
        public var type: ElevenLabs.ProjectCreationMetaResponseModel.TypeValue

        public init(creationProgress: Double, status: ElevenLabs.ProjectCreationMetaResponseModel.Status, type: ElevenLabs.ProjectCreationMetaResponseModel.TypeValue) {
            self.creationProgress = creationProgress
            self.status = status
            self.type = type
        }
    }
}

extension ElevenLabs.ProjectCreationMetaResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "pending": .pending
            case "creating": .creating
            case "finished": .finished
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .pending: "pending"
        case .creating: "creating"
        case .finished: "finished"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectCreationMetaResponseModel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blank": .blank
            case "generate_podcast": .generatePodcast
            case "auto_assign_voices": .autoAssignVoices
            case "dub_video": .dubVideo
            case "import_speech": .importSpeech
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blank: "blank"
        case .generatePodcast: "generate_podcast"
        case .autoAssignVoices: "auto_assign_voices"
        case .dubVideo: "dub_video"
        case .importSpeech: "import_speech"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectCreationMetaResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case pending
        case creating
        case finished
        case failed
        case other(String)
    }
}

extension ElevenLabs.ProjectCreationMetaResponseModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blank
        case generatePodcast
        case autoAssignVoices
        case dubVideo
        case importSpeech
        case other(String)
    }
}
