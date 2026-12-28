public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallingPeriodPolicy: Hashable, Sendable, JSON.Coded {
        public var weekdays: [Int64]
        public var intervals: [ElevenLabs.CallingIntervalPolicy]

        public init(weekdays: [Int64], intervals: [ElevenLabs.CallingIntervalPolicy]) {
            self.weekdays = weekdays
            self.intervals = intervals
        }
    }
}
