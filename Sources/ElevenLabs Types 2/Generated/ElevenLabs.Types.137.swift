public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RAGIndexOverviewEmbeddingModelResponseModel: Hashable, Sendable, JSON.Coded {
        public var model: ElevenLabs.RAGIndexOverviewEmbeddingModelResponseModel.Model
        public var usedBytes: Int64

        public init(model: ElevenLabs.RAGIndexOverviewEmbeddingModelResponseModel.Model, usedBytes: Int64) {
            self.model = model
            self.usedBytes = usedBytes
        }
    }
}

extension ElevenLabs.RAGIndexOverviewEmbeddingModelResponseModel.Model {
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

extension ElevenLabs.RAGIndexOverviewEmbeddingModelResponseModel {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e5Mistral7BInstruct
        case multilingualE5LargeInstruct
        case other(String)
    }
}
