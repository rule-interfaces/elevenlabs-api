public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RagRetrievalInfo: Hashable, Sendable, JSON.Coded {
        public var chunks: [ElevenLabs.RagChunkMetadata]
        public var embeddingModel: ElevenLabs.RagRetrievalInfo.EmbeddingModel
        public var retrievalQuery: String
        public var ragLatencySecs: Double
        public var usedChunkIds: [String]?

        public init(chunks: [ElevenLabs.RagChunkMetadata], embeddingModel: ElevenLabs.RagRetrievalInfo.EmbeddingModel, retrievalQuery: String, ragLatencySecs: Double, usedChunkIds: [String]? = nil) {
            self.chunks = chunks
            self.embeddingModel = embeddingModel
            self.retrievalQuery = retrievalQuery
            self.ragLatencySecs = ragLatencySecs
            self.usedChunkIds = usedChunkIds
        }
    }
}

extension ElevenLabs.RagRetrievalInfo.EmbeddingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "e5_mistral_7b_instruct": .e5Mistral7BInstruct
            case "multilingual_e5_large_instruct": .multilingualE5LargeInstruct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .e5Mistral7BInstruct: "e5_mistral_7b_instruct"
        case .multilingualE5LargeInstruct: "multilingual_e5_large_instruct"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.RagRetrievalInfo {
    public enum EmbeddingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e5Mistral7BInstruct
        case multilingualE5LargeInstruct
        case other(String)
    }
}
