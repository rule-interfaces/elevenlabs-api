public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeadsProgress: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var uncalled: Int64
        public var leadsNeedingAttention: Int64
        public var active: Int64
        public var finished: Int64
        public var finishedByDisposition: [String: Int64]

        public init(total: Int64, uncalled: Int64, leadsNeedingAttention: Int64, active: Int64, finished: Int64, finishedByDisposition: [String: Int64]) {
            self.total = total
            self.uncalled = uncalled
            self.leadsNeedingAttention = leadsNeedingAttention
            self.active = active
            self.finished = finished
            self.finishedByDisposition = finishedByDisposition
        }
    }
}
