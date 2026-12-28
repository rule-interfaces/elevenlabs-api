public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MusicFinetuneResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var tags: [String]
        public var modelId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var visibility: ElevenLabs.MusicFinetuneResponseModel.Visibility
        public var createdBy: ElevenLabs.MusicFinetuneResponseModel.CreatedBy
        public var status: ElevenLabs.MusicFinetuneResponseModel.Status
        public var trainingProgress: Double
        public var primaryGenre: String?
        public var failureReason: ElevenLabs.MusicFinetuneResponseModel.FailureReason?

        public init(
            id: String,
            name: String,
            tags: [String],
            modelId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            visibility: ElevenLabs.MusicFinetuneResponseModel.Visibility,
            createdBy: ElevenLabs.MusicFinetuneResponseModel.CreatedBy,
            status: ElevenLabs.MusicFinetuneResponseModel.Status,
            trainingProgress: Double,
            primaryGenre: String? = nil,
            failureReason: ElevenLabs.MusicFinetuneResponseModel.FailureReason? = nil
        ) {
            self.id = id
            self.name = name
            self.tags = tags
            self.modelId = modelId
            self.createdAt = createdAt
            self.visibility = visibility
            self.createdBy = createdBy
            self.status = status
            self.trainingProgress = trainingProgress
            self.primaryGenre = primaryGenre
            self.failureReason = failureReason
        }
    }
}

extension ElevenLabs.MusicFinetuneResponseModel.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "workspace": .workspace
            case "public": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .workspace: "workspace"
        case .`public`: "public"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MusicFinetuneResponseModel.CreatedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self": .`self`
            case "workspace": .workspace
            case "elevenlabs": .elevenlabs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "self"
        case .workspace: "workspace"
        case .elevenlabs: "elevenlabs"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MusicFinetuneResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MusicFinetuneResponseModel.FailureReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio_processing_failed": .audioProcessingFailed
            case "copyright_violation": .copyrightViolation
            case "training_failed": .trainingFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audioProcessingFailed: "audio_processing_failed"
        case .copyrightViolation: "copyright_violation"
        case .trainingFailed: "training_failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MusicFinetuneResponseModel {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case workspace
        case `public`
        case other(String)
    }
}

extension ElevenLabs.MusicFinetuneResponseModel {
    public enum CreatedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case workspace
        case elevenlabs
        case other(String)
    }
}

extension ElevenLabs.MusicFinetuneResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case failed
        case blocked
        case other(String)
    }
}

extension ElevenLabs.MusicFinetuneResponseModel {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audioProcessingFailed
        case copyrightViolation
        case trainingFailed
        case other(String)
    }
}
