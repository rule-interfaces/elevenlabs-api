public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkMove: BulkMove.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Request.Create) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/bulk-move"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var documentIds: [String]
        public var moveTo: String?

        public init(documentIds: [String], moveTo: String? = nil) {
            self.documentIds = documentIds
            self.moveTo = moveTo
        }
    }
}
