public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingBlocksMetadataModel: Hashable, Sendable, JSON.Coded {
        public var blockIds: [String]
        public var targetGlobalOffsetMs: Int64?

        public init(blockIds: [String], targetGlobalOffsetMs: Int64? = nil) {
            self.blockIds = blockIds
            self.targetGlobalOffsetMs = targetGlobalOffsetMs
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingExternalAudiosMetadataModel: Hashable, Sendable, JSON.Coded {
        public var externalAudioIds: [String]
        public var targetGlobalOffsetMs: Int64?

        public init(externalAudioIds: [String], targetGlobalOffsetMs: Int64? = nil) {
            self.externalAudioIds = externalAudioIds
            self.targetGlobalOffsetMs = targetGlobalOffsetMs
        }
    }
}
