public import Coder
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingProjectResponse: Hashable, Sendable, JSON.Coded {
        public var projectId: String
        public var status: ElevenLabs.DubbingProjectResponse.Status
        public var revision: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reference: String?
        public var sourceLanguage: String?
        public var modelId: String?
        public var media: ElevenLabs.DubbingSourceMediaInfo?
        public var languageIds: [String]?
        public var webhookIds: [String]?
        public var error: ElevenLabs.DubbingError?
        public var warnings: [ElevenLabs.VoicesNotPermittedWarning]?

        public init(
            projectId: String,
            status: ElevenLabs.DubbingProjectResponse.Status,
            revision: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            reference: String? = nil,
            sourceLanguage: String? = nil,
            modelId: String? = nil,
            media: ElevenLabs.DubbingSourceMediaInfo? = nil,
            languageIds: [String]? = nil,
            webhookIds: [String]? = nil,
            error: ElevenLabs.DubbingError? = nil,
            warnings: [ElevenLabs.VoicesNotPermittedWarning]? = nil
        ) {
            self.projectId = projectId
            self.status = status
            self.revision = revision
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.reference = reference
            self.sourceLanguage = sourceLanguage
            self.modelId = modelId
            self.media = media
            self.languageIds = languageIds
            self.webhookIds = webhookIds
            self.error = error
            self.warnings = warnings
        }
    }
}

extension ElevenLabs.DubbingProjectResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "preparing": .preparing
            case "processing": .processing
            case "ready": .ready
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .preparing: "preparing"
        case .processing: "processing"
        case .ready: "ready"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.DubbingProjectResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case preparing
        case processing
        case ready
        case failed
        case other(String)
    }
}
