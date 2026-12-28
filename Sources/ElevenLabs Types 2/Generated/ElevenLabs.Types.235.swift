public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientDeliveryCounts: Hashable, Sendable, JSON.Coded {
        public var sent: Int64?
        public var delivered: Int64?
        public var read: Int64?
        public var replied: Int64?
        public var failed: Int64?

        public init(sent: Int64? = nil, delivered: Int64? = nil, read: Int64? = nil, replied: Int64? = nil, failed: Int64? = nil) {
            self.sent = sent
            self.delivered = delivered
            self.read = read
            self.replied = replied
            self.failed = failed
        }
    }
}
