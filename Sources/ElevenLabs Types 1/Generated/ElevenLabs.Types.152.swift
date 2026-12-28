public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationProgress: Hashable, Sendable, JSON.Coded {
        public var scheduled: Int64
        public var scheduledByType: [String: Int64]
        public var awaitingPermission: Int64
        public var inProgress: Int64
        public var awaitingAnalysis: Int64

        public init(scheduled: Int64, scheduledByType: [String: Int64], awaitingPermission: Int64, inProgress: Int64, awaitingAnalysis: Int64) {
            self.scheduled = scheduled
            self.scheduledByType = scheduledByType
            self.awaitingPermission = awaitingPermission
            self.inProgress = inProgress
            self.awaitingAnalysis = awaitingAnalysis
        }
    }
}
