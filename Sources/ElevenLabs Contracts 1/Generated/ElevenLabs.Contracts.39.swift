public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.ExportUserMemoryResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "user-memory/export"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}
