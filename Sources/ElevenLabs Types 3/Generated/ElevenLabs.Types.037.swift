public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDocumentChunkingOverrideResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var effectiveChunkingOverride: ElevenLabs.ChunkingOverride
        public var inheritedChunkingOverride: ElevenLabs.ChunkingOverride
        public var chunkingOverride: ElevenLabs.ChunkingOverride?

        public init(id: String, effectiveChunkingOverride: ElevenLabs.ChunkingOverride, inheritedChunkingOverride: ElevenLabs.ChunkingOverride, chunkingOverride: ElevenLabs.ChunkingOverride? = nil) {
            self.id = id
            self.effectiveChunkingOverride = effectiveChunkingOverride
            self.inheritedChunkingOverride = inheritedChunkingOverride
            self.chunkingOverride = chunkingOverride
        }
    }
}
