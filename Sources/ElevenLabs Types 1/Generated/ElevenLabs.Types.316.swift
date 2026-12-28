public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CueOptionsRequest: Hashable, Sendable, JSON.Coded {
        public var minDurationMs: Int64?
        public var maxDurationMs: Int64?
        public var maxLinesPerCue: Int64?
        public var maxCharsPerLine: Int64?
        public var maxCharsPerS: Int64?
        public var minGapBetweenCuesFrames: Int64?

        public init(
            minDurationMs: Int64? = nil,
            maxDurationMs: Int64? = nil,
            maxLinesPerCue: Int64? = nil,
            maxCharsPerLine: Int64? = nil,
            maxCharsPerS: Int64? = nil,
            minGapBetweenCuesFrames: Int64? = nil
        ) {
            self.minDurationMs = minDurationMs
            self.maxDurationMs = maxDurationMs
            self.maxLinesPerCue = maxLinesPerCue
            self.maxCharsPerLine = maxCharsPerLine
            self.maxCharsPerS = maxCharsPerS
            self.minGapBetweenCuesFrames = minGapBetweenCuesFrames
        }
    }
}
