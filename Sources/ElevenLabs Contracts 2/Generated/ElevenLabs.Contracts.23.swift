public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SourceFileUrl: SourceFileUrl.Interface, Sendable {
        public protocol Interface {
            func get(documentationId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.KnowledgeBaseSourceFileUrlResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.SourceFileUrl: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.SourceFileUrl.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/knowledge-base/crawl/{}")
        "v1/convai/knowledge-base"
        \.documentationId
        "source-file-url"
    }
}
