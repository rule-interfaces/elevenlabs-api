public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RAGDocumentIndexUsage: Hashable, Sendable, JSON.Coded {
        public var usedBytes: Int64

        public init(usedBytes: Int64) {
            self.usedBytes = usedBytes
        }
    }
}
