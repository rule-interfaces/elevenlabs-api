public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RAGDocumentIndexResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var model: ElevenLabs.RAGDocumentIndexResponseModel.Model
        public var status: ElevenLabs.RAGDocumentIndexResponseModel.Status
        public var progressPercentage: Double
        public var documentModelIndexUsage: ElevenLabs.RAGDocumentIndexUsage

        public init(
            id: String,
            model: ElevenLabs.RAGDocumentIndexResponseModel.Model,
            status: ElevenLabs.RAGDocumentIndexResponseModel.Status,
            progressPercentage: Double,
            documentModelIndexUsage: ElevenLabs.RAGDocumentIndexUsage
        ) {
            self.id = id
            self.model = model
            self.status = status
            self.progressPercentage = progressPercentage
            self.documentModelIndexUsage = documentModelIndexUsage
        }
    }
}

extension ElevenLabs.RAGDocumentIndexResponseModel.Model {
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

extension ElevenLabs.RAGDocumentIndexResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "created": .created
            case "processing": .processing
            case "failed": .failed
            case "succeeded": .succeeded
            case "rag_limit_exceeded": .ragLimitExceeded
            case "document_too_small": .documentTooSmall
            case "cannot_index_folder": .cannotIndexFolder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .created: "created"
        case .processing: "processing"
        case .failed: "failed"
        case .succeeded: "succeeded"
        case .ragLimitExceeded: "rag_limit_exceeded"
        case .documentTooSmall: "document_too_small"
        case .cannotIndexFolder: "cannot_index_folder"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.RAGDocumentIndexResponseModel {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e5Mistral7BInstruct
        case multilingualE5LargeInstruct
        case other(String)
    }
}

extension ElevenLabs.RAGDocumentIndexResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case created
        case processing
        case failed
        case succeeded
        case ragLimitExceeded
        case documentTooSmall
        case cannotIndexFolder
        case other(String)
    }
}
