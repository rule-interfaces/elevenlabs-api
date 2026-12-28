public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func create(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Request.Create) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "simulate-conversation/stream"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var simulationSpecification: ElevenLabs.ConversationSimulationSpecification
        public var extraEvaluationCriteria: [ElevenLabs.PromptEvaluationCriteria]?
        public var newTurnsLimit: Int64?

        public init(simulationSpecification: ElevenLabs.ConversationSimulationSpecification, extraEvaluationCriteria: [ElevenLabs.PromptEvaluationCriteria]? = nil, newTurnsLimit: Int64? = nil) {
            self.simulationSpecification = simulationSpecification
            self.extraEvaluationCriteria = extraEvaluationCriteria
            self.newTurnsLimit = newTurnsLimit
        }
    }
}
