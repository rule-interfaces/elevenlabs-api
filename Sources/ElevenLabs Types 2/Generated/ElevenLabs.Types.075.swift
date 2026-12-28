public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRangeModel: Hashable, Sendable, JSON.Coded {
        public var startHour: Int64
        public var startMinute: Int64
        public var endHour: Int64
        public var endMinute: Int64

        public init(startHour: Int64, startMinute: Int64, endHour: Int64, endMinute: Int64) {
            self.startHour = startHour
            self.startMinute = startMinute
            self.endHour = endHour
            self.endMinute = endMinute
        }
    }
}
