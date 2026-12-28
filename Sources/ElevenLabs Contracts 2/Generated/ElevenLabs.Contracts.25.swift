public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chunks: Chunks.Interface, Sendable {
        public protocol Interface {
            func list(
                documentationId: String,
                _ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.KnowledgeBaseDocumentChunksResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/knowledge-base/crawl/{}")
        "v1/convai/knowledge-base"
        \.documentationId
        "chunks"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var embeddingModel: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery.EmbeddingModel
        public var pageSize: Int64?
        public var cursor: String?

        public init(embeddingModel: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery.EmbeddingModel, pageSize: Int64? = nil, cursor: String? = nil) {
            self.embeddingModel = embeddingModel
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery.EmbeddingModel {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery {
    public enum EmbeddingModel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case e5Mistral7BInstruct = "e5_mistral_7b_instruct"
        case multilingualE5LargeInstruct = "multilingual_e5_large_instruct"
    }
}
