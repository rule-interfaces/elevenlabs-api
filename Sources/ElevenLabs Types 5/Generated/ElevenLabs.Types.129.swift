public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SongSection: Hashable, Sendable, JSON.Coded {
        public var sectionName: String
        public var positiveLocalStyles: [String]
        public var negativeLocalStyles: [String]
        public var durationMs: Int64
        public var lines: [String]
        public var sourceFrom: ElevenLabs.SectionSource?

        public init(sectionName: String, positiveLocalStyles: [String], negativeLocalStyles: [String], durationMs: Int64, lines: [String], sourceFrom: ElevenLabs.SectionSource? = nil) {
            self.sectionName = sectionName
            self.positiveLocalStyles = positiveLocalStyles
            self.negativeLocalStyles = negativeLocalStyles
            self.durationMs = durationMs
            self.lines = lines
            self.sourceFrom = sourceFrom
        }
    }
}
