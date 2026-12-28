public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationResponse: Hashable, Sendable, JSON.Coded {
        public var batchId: String
        public var operation: String
        public var status: ElevenLabs.BulkOperationResponse.Status
        public var counts: ElevenLabs.BulkOperationCounts
        public var createdAtUnix: Int64
        public var updatedAtUnix: Int64
        public var rows: [ElevenLabs.BulkOperationRowResponse]
        public var error: ElevenLabs.BulkOperationError?
        public var completedAtUnix: Int64?

        public init(
            batchId: String,
            operation: String,
            status: ElevenLabs.BulkOperationResponse.Status,
            counts: ElevenLabs.BulkOperationCounts,
            createdAtUnix: Int64,
            updatedAtUnix: Int64,
            rows: [ElevenLabs.BulkOperationRowResponse],
            error: ElevenLabs.BulkOperationError? = nil,
            completedAtUnix: Int64? = nil
        ) {
            self.batchId = batchId
            self.operation = operation
            self.status = status
            self.counts = counts
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.rows = rows
            self.error = error
            self.completedAtUnix = completedAtUnix
        }
    }
}

extension ElevenLabs.BulkOperationResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "completed": .completed
            case "completed_with_errors": .completedWithErrors
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .completed: "completed"
        case .completedWithErrors: "completed_with_errors"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BulkOperationResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case completed
        case completedWithErrors
        case failed
        case other(String)
    }
}
