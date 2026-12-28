public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentedJsonExportOptions: Hashable, Sendable, JSON.Coded {
        public let format: ElevenLabs.SegmentedJsonExportOptions.Format
        public var includeSpeakers: Bool?
        public var includeTimestamps: Bool?
        public var segmentOnSilenceLongerThanS: Double?
        public var maxSegmentDurationS: Double?
        public var maxSegmentChars: Int64?

        public init(includeSpeakers: Bool? = nil, includeTimestamps: Bool? = nil, segmentOnSilenceLongerThanS: Double? = nil, maxSegmentDurationS: Double? = nil, maxSegmentChars: Int64? = nil) {
            self.includeSpeakers = includeSpeakers
            self.includeTimestamps = includeTimestamps
            self.segmentOnSilenceLongerThanS = segmentOnSilenceLongerThanS
            self.maxSegmentDurationS = maxSegmentDurationS
            self.maxSegmentChars = maxSegmentChars
            self.format = .segmentedJson
        }

        private init(
            format: ElevenLabs.SegmentedJsonExportOptions.Format,
            includeSpeakers: Bool?,
            includeTimestamps: Bool?,
            segmentOnSilenceLongerThanS: Double?,
            maxSegmentDurationS: Double?,
            maxSegmentChars: Int64?
        ) {
            self.format = format
            self.includeSpeakers = includeSpeakers
            self.includeTimestamps = includeTimestamps
            self.segmentOnSilenceLongerThanS = segmentOnSilenceLongerThanS
            self.maxSegmentDurationS = maxSegmentDurationS
            self.maxSegmentChars = maxSegmentChars
        }
    }
}

extension ElevenLabs.SegmentedJsonExportOptions.Format {
    public var description: String { rawValue }
}

extension ElevenLabs.SegmentedJsonExportOptions {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segmentedJson = "segmented_json"
    }
}
