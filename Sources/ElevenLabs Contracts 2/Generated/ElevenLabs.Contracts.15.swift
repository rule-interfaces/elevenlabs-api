public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Text: Text.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/text"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var name: String?
        public var parentFolderId: String?

        public init(text: String, name: String? = nil, parentFolderId: String? = nil) {
            self.text = text
            self.name = name
            self.parentFolderId = parentFolderId
        }
    }
}
