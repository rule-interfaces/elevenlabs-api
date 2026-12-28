public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.AgentTesting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentTestFolderResponseModel
            func get(folderId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentTestFolderResponseModel
            func update(folderId: String, _ request: ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentTestFolderResponseModel
            func delete(folderId: String, _ query: ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.DeleteQuery) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Folders: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agent-testing/folders"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agent-testing/folders"
        \.folderId
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/agent-testing/folders"
        \.folderId
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.Update.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/agent-testing/folders"
        \.folderId
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.DeleteQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Folders {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parentFolderId: String?

        public init(name: String, parentFolderId: String? = nil) {
            self.name = name
            self.parentFolderId = parentFolderId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}
