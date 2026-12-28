public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrCreateRAGIndexRequestModel: Hashable, Sendable, JSON.Coded {
        public var documentId: String
        public var createIfMissing: Bool
        public var model: ElevenLabs.GetOrCreateRAGIndexRequestModel.Model

        public init(documentId: String, createIfMissing: Bool, model: ElevenLabs.GetOrCreateRAGIndexRequestModel.Model) {
            self.documentId = documentId
            self.createIfMissing = createIfMissing
            self.model = model
        }
    }
}

extension ElevenLabs.GetOrCreateRAGIndexRequestModel.Model {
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

extension ElevenLabs.GetOrCreateRAGIndexRequestModel {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e5Mistral7BInstruct
        case multilingualE5LargeInstruct
        case other(String)
    }
}
