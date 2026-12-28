public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentSubtitleFrame: Hashable, Sendable, JSON.Coded {
        public var startTime: Double
        public var endTime: Double
        public var lines: [String]

        public init(startTime: Double, endTime: Double, lines: [String]) {
            self.startTime = startTime
            self.endTime = endTime
            self.lines = lines
        }
    }
}
