public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RagIndex: RagIndex.Interface, Sendable {
        public protocol Interface {
            func get() async throws(ElevenLabs.Failure) -> ElevenLabs.RAGIndexOverviewResponseModel
            func create(
                _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateRequest
            ) async throws(ElevenLabs.Failure) -> [String: ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Reply.CreateRequest]
            func get(documentationId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.RAGDocumentIndexesResponseModel
            func create(
                documentationId: String,
                _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.RAGDocumentIndexResponseModel
            func delete(documentationId: String, ragIndexId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.RAGDocumentIndexResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/knowledge-base/rag-index"
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/rag-index"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateRequest.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.GetDocumentationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/knowledge-base/crawl/{}")
        "v1/convai/knowledge-base"
        \.documentationId
        "rag-index"
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.CreateDocumentationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base"
        \.documentationId
        "rag-index"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/knowledge-base"
        \.documentationId
        "rag-index"
        \.ragIndexId
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRequest: Hashable, Sendable, JSON.Coded {
        public var items: [ElevenLabs.GetOrCreateRAGIndexRequestModel]

        public init(items: [ElevenLabs.GetOrCreateRAGIndexRequestModel]) {
            self.items = items
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDocumentationId: Hashable, Sendable, JSON.Coded {
        public var model: ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId.Model

        public init(model: ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId.Model) {
            self.model = model
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex {
    public enum Reply {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Reply {
    public enum CreateRequest: Hashable, Sendable, JSON.Coded {
        indirect case ragIndexBatchSuccessfulResponseModel(ElevenLabs.RAGIndexBatchSuccessfulResponseModel)
        indirect case batchFailureResponseModel(ElevenLabs.BatchFailureResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Reply.CreateRequest {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("failure") { return .batchFailureResponseModel(try ElevenLabs.BatchFailureResponseModel.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("success") { return .ragIndexBatchSuccessfulResponseModel(try ElevenLabs.RAGIndexBatchSuccessfulResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ragIndexBatchSuccessfulResponseModel(let value): try ElevenLabs.RAGIndexBatchSuccessfulResponseModel.coder.json(value)
                case .batchFailureResponseModel(let value): try ElevenLabs.BatchFailureResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId.Model {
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

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e5Mistral7BInstruct
        case multilingualE5LargeInstruct
        case other(String)
    }
}
