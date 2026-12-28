public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chunk: Chunk.Interface, Sendable {
        public protocol Interface {
            func get(
                documentationId: String,
                chunkId: String,
                _ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.KnowledgeBaseDocumentChunkResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/knowledge-base"
        \.documentationId
        "chunk"
        \.chunkId
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var embeddingModel: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery.EmbeddingModel?

        public init(embeddingModel: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery.EmbeddingModel? = nil) {
            self.embeddingModel = embeddingModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery.EmbeddingModel {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery {
    public enum EmbeddingModel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case e5Mistral7BInstruct = "e5_mistral_7b_instruct"
        case multilingualE5LargeInstruct = "multilingual_e5_large_instruct"
    }
}
