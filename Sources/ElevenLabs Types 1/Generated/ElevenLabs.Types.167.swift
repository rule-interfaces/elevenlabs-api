public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var succeeded: Int64
        public var failed: Int64
        public var pending: Int64

        public init(total: Int64, succeeded: Int64, failed: Int64, pending: Int64) {
            self.total = total
            self.succeeded = succeeded
            self.failed = failed
            self.pending = pending
        }
    }
}
