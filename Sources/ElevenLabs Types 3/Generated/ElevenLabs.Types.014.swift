public import Coder
public import ElevenLabs_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LipsyncResponse: Hashable, Sendable, JSON.Coded {
        public var lipsyncId: String
        public var status: ElevenLabs.LipsyncResponse.Status
        public var modelId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reference: String?
        public var durationS: Double?
        public var outputs: ElevenLabs.LipsyncOutputs?
        public var error: ElevenLabs.DubbingError?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            lipsyncId: String,
            status: ElevenLabs.LipsyncResponse.Status,
            modelId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            reference: String? = nil,
            durationS: Double? = nil,
            outputs: ElevenLabs.LipsyncOutputs? = nil,
            error: ElevenLabs.DubbingError? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.lipsyncId = lipsyncId
            self.status = status
            self.modelId = modelId
            self.createdAt = createdAt
            self.reference = reference
            self.durationS = durationS
            self.outputs = outputs
            self.error = error
            self.completedAt = completedAt
            self.expiresAt = expiresAt
        }
    }
}

extension ElevenLabs.LipsyncResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preparing": .preparing
            case "queued": .queued
            case "processing": .processing
            case "completed": .completed
            case "failed": .failed
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preparing: "preparing"
        case .queued: "queued"
        case .processing: "processing"
        case .completed: "completed"
        case .failed: "failed"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.LipsyncResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preparing
        case queued
        case processing
        case completed
        case failed
        case rejected
        case other(String)
    }
}
