public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMDeprecationConfigModel: Hashable, Sendable, JSON.Coded {
        public var warningStartDays: Int64
        public var fallbackStartDays: Int64
        public var fallbackCompleteDays: Int64
        public var fallbackStartPercentage: Int64
        public var fallbackCompletePercentage: Int64

        public init(warningStartDays: Int64, fallbackStartDays: Int64, fallbackCompleteDays: Int64, fallbackStartPercentage: Int64, fallbackCompletePercentage: Int64) {
            self.warningStartDays = warningStartDays
            self.fallbackStartDays = fallbackStartDays
            self.fallbackCompleteDays = fallbackCompleteDays
            self.fallbackStartPercentage = fallbackStartPercentage
            self.fallbackCompletePercentage = fallbackCompletePercentage
        }
    }
}
