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
    public struct Folder: Folder.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/folder"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parentFolderId: String?
        public var enableAutoSync: Bool?
        public var autoRemove: Bool?
        public var minimumFrequencyDays: Int64?

        public init(name: String, parentFolderId: String? = nil, enableAutoSync: Bool? = nil, autoRemove: Bool? = nil, minimumFrequencyDays: Int64? = nil) {
            self.name = name
            self.parentFolderId = parentFolderId
            self.enableAutoSync = enableAutoSync
            self.autoRemove = autoRemove
            self.minimumFrequencyDays = minimumFrequencyDays
        }
    }
}
