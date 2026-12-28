public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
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
    public struct ChunkingOverride: ChunkingOverride.Interface, Sendable {
        public protocol Interface {
            func get(documentationId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetDocumentChunkingOverrideResponseModel
            func update(
                documentationId: String,
                _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateDocumentChunkingOverrideResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/knowledge-base/crawl/{}")
        "v1/convai/knowledge-base"
        \.documentationId
        "chunking-override"
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/knowledge-base"
        \.documentationId
        "chunking-override"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var chunkingOverride: ElevenLabs.ChunkingOverrideRequestModel?

        public init(chunkingOverride: ElevenLabs.ChunkingOverrideRequestModel? = nil) {
            self.chunkingOverride = chunkingOverride
        }
    }
}
