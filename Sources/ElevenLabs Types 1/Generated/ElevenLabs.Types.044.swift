public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkingOverrideRequestModel: Hashable, Sendable, JSON.Coded {
        public var maxChunkSize: Int64?
        public var overlapPercentage: Int64?
        public var customSeparators: [String]?

        public init(maxChunkSize: Int64? = nil, overlapPercentage: Int64? = nil, customSeparators: [String]? = nil) {
            self.maxChunkSize = maxChunkSize
            self.overlapPercentage = overlapPercentage
            self.customSeparators = customSeparators
        }
    }
}
