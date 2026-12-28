public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TxtExportOptions: Hashable, Sendable, JSON.Coded {
        public let format: ElevenLabs.TxtExportOptions.Format
        public var maxCharactersPerLine: Int64?
        public var includeSpeakers: Bool?
        public var includeTimestamps: Bool?
        public var segmentOnSilenceLongerThanS: Double?
        public var maxSegmentDurationS: Double?
        public var maxSegmentChars: Int64?

        public init(
            maxCharactersPerLine: Int64? = nil,
            includeSpeakers: Bool? = nil,
            includeTimestamps: Bool? = nil,
            segmentOnSilenceLongerThanS: Double? = nil,
            maxSegmentDurationS: Double? = nil,
            maxSegmentChars: Int64? = nil
        ) {
            self.maxCharactersPerLine = maxCharactersPerLine
            self.includeSpeakers = includeSpeakers
            self.includeTimestamps = includeTimestamps
            self.segmentOnSilenceLongerThanS = segmentOnSilenceLongerThanS
            self.maxSegmentDurationS = maxSegmentDurationS
            self.maxSegmentChars = maxSegmentChars
            self.format = .txt
        }

        private init(
            format: ElevenLabs.TxtExportOptions.Format,
            maxCharactersPerLine: Int64?,
            includeSpeakers: Bool?,
            includeTimestamps: Bool?,
            segmentOnSilenceLongerThanS: Double?,
            maxSegmentDurationS: Double?,
            maxSegmentChars: Int64?
        ) {
            self.format = format
            self.maxCharactersPerLine = maxCharactersPerLine
            self.includeSpeakers = includeSpeakers
            self.includeTimestamps = includeTimestamps
            self.segmentOnSilenceLongerThanS = segmentOnSilenceLongerThanS
            self.maxSegmentDurationS = maxSegmentDurationS
            self.maxSegmentChars = maxSegmentChars
        }
    }
}

extension ElevenLabs.TxtExportOptions.Format {
    public var description: String { rawValue }
}

extension ElevenLabs.TxtExportOptions {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case txt
    }
}
