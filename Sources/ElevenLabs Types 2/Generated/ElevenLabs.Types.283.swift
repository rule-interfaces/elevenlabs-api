public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RagChunkMetadata: Hashable, Sendable, JSON.Coded {
        public var documentId: String
        public var chunkId: String
        public var vectorDistance: Double

        public init(documentId: String, chunkId: String, vectorDistance: Double) {
            self.documentId = documentId
            self.chunkId = chunkId
            self.vectorDistance = vectorDistance
        }
    }
}
