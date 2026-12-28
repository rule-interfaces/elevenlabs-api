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
    public struct Url: Url.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/url"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var name: String?
        public var parentFolderId: String?
        public var enableAutoSync: Bool?
        public var autoRemove: Bool?
        public var minimumFrequencyDays: Int64?

        public init(url: String, name: String? = nil, parentFolderId: String? = nil, enableAutoSync: Bool? = nil, autoRemove: Bool? = nil, minimumFrequencyDays: Int64? = nil) {
            self.url = url
            self.name = name
            self.parentFolderId = parentFolderId
            self.enableAutoSync = enableAutoSync
            self.autoRemove = autoRemove
            self.minimumFrequencyDays = minimumFrequencyDays
        }
    }
}
