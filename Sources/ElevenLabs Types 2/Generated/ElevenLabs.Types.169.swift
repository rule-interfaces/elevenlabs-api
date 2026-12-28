public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationRowResponse: Hashable, Sendable, JSON.Coded {
        public var row: Int64
        public var status: ElevenLabs.BulkOperationRowResponse.Status
        public var workspaceId: String?
        public var error: ElevenLabs.BulkOperationError?
        public var result: JSON?

        public init(row: Int64, status: ElevenLabs.BulkOperationRowResponse.Status, workspaceId: String? = nil, error: ElevenLabs.BulkOperationError? = nil, result: JSON? = nil) {
            self.row = row
            self.status = status
            self.workspaceId = workspaceId
            self.error = error
            self.result = result
        }
    }
}

extension ElevenLabs.BulkOperationRowResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BulkOperationRowResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case succeeded
        case failed
        case other(String)
    }
}
