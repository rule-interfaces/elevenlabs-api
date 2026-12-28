public import Coder
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingLanguageResponse: Hashable, Sendable, JSON.Coded {
        public var languageId: String
        public var projectId: String
        public var targetLanguage: String
        public var status: ElevenLabs.DubbingLanguageResponse.Status
        public var revision: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modelId: String?
        public var voiceSettings: ElevenLabs.VoiceSettings?
        public var outputs: ElevenLabs.DubbingLanguageOutputs?
        public var outputRevision: Int64?
        public var error: ElevenLabs.DubbingError?
        public var warnings: [ElevenLabs.VoicesNotPermittedWarning]?

        public init(
            languageId: String,
            projectId: String,
            targetLanguage: String,
            status: ElevenLabs.DubbingLanguageResponse.Status,
            revision: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modelId: String? = nil,
            voiceSettings: ElevenLabs.VoiceSettings? = nil,
            outputs: ElevenLabs.DubbingLanguageOutputs? = nil,
            outputRevision: Int64? = nil,
            error: ElevenLabs.DubbingError? = nil,
            warnings: [ElevenLabs.VoicesNotPermittedWarning]? = nil
        ) {
            self.languageId = languageId
            self.projectId = projectId
            self.targetLanguage = targetLanguage
            self.status = status
            self.revision = revision
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.modelId = modelId
            self.voiceSettings = voiceSettings
            self.outputs = outputs
            self.outputRevision = outputRevision
            self.error = error
            self.warnings = warnings
        }
    }
}

extension ElevenLabs.DubbingLanguageResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "processing": .processing
            case "completed": .completed
            case "stale": .stale
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .processing: "processing"
        case .completed: "completed"
        case .stale: "stale"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.DubbingLanguageResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case processing
        case completed
        case stale
        case failed
        case other(String)
    }
}
