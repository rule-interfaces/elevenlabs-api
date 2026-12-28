public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDocumentChunkingOverrideResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var reindexQueued: Bool
        public var chunkingOverride: ElevenLabs.ChunkingOverride?

        public init(id: String, reindexQueued: Bool, chunkingOverride: ElevenLabs.ChunkingOverride? = nil) {
            self.id = id
            self.reindexQueued = reindexQueued
            self.chunkingOverride = chunkingOverride
        }
    }
}
