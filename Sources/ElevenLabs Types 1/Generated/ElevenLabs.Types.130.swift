public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRefreshStatus: Hashable, Sendable, JSON.Coded {
        public var status: ElevenLabs.FileRefreshStatus.Status?
        public var enqueuedAt: Int64?
        public var startedAt: Int64?
        public var completedAt: Int64?
        public var lastSyncedAt: Int64?
        public var errorMessage: String?

        public init(
            status: ElevenLabs.FileRefreshStatus.Status? = nil,
            enqueuedAt: Int64? = nil,
            startedAt: Int64? = nil,
            completedAt: Int64? = nil,
            lastSyncedAt: Int64? = nil,
            errorMessage: String? = nil
        ) {
            self.status = status
            self.enqueuedAt = enqueuedAt
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.lastSyncedAt = lastSyncedAt
            self.errorMessage = errorMessage
        }
    }
}

extension ElevenLabs.FileRefreshStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "processing": .processing
            case "succeeded": .succeeded
            case "failed": .failed
            case "skipped": .skipped
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .processing: "processing"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .skipped: "skipped"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.FileRefreshStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case processing
        case succeeded
        case failed
        case skipped
        case cancelled
        case other(String)
    }
}
