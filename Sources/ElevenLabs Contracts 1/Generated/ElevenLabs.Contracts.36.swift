public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Erase: Erase.Interface, Sendable {
        public protocol Interface {
            func create(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.EraseUserMemoryResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "user-memory/erase"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var optOut: Bool?

        public init(userId: String, optOut: Bool? = nil) {
            self.userId = userId
            self.optOut = optOut
        }
    }
}
