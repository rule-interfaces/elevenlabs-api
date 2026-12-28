public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RAGIndexOverviewResponseModel: Hashable, Sendable, JSON.Coded {
        public var totalUsedBytes: Int64
        public var totalMaxBytes: Int64
        public var models: [ElevenLabs.RAGIndexOverviewEmbeddingModelResponseModel]

        public init(totalUsedBytes: Int64, totalMaxBytes: Int64, models: [ElevenLabs.RAGIndexOverviewEmbeddingModelResponseModel]) {
            self.totalUsedBytes = totalUsedBytes
            self.totalMaxBytes = totalMaxBytes
            self.models = models
        }
    }
}
