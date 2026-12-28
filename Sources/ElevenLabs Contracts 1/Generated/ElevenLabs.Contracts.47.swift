public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts1.V1.Convai.AgentTesting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Request.CreateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentTestResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Create: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agent-testing/create"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Request.CreateBody.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Create {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case createResponseUnitTestRequest(ElevenLabs.CreateResponseUnitTestRequest)
        indirect case createToolCallUnitTestRequest(ElevenLabs.CreateToolCallUnitTestRequest)
        indirect case createSimulationTestRequest(ElevenLabs.CreateSimulationTestRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Request.CreateBody {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .createResponseUnitTestRequest(try ElevenLabs.CreateResponseUnitTestRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool") { return .createToolCallUnitTestRequest(try ElevenLabs.CreateToolCallUnitTestRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("simulation") { return .createSimulationTestRequest(try ElevenLabs.CreateSimulationTestRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createResponseUnitTestRequest(let value): try ElevenLabs.CreateResponseUnitTestRequest.coder.json(value)
                case .createToolCallUnitTestRequest(let value): try ElevenLabs.CreateToolCallUnitTestRequest.coder.json(value)
                case .createSimulationTestRequest(let value): try ElevenLabs.CreateSimulationTestRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
