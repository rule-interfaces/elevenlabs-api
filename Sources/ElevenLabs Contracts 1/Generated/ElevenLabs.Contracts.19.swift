public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SimulateConversation: SimulateConversation.Interface, Sendable {
        public protocol Interface {
            var stream: ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream { get }
            func callAsFunction(
                agentId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.RequestValues.CallAsFunction
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentSimulatedChatTestResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "simulate-conversation"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.RequestValues.CallAsFunction.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation {
    public enum RequestValues {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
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
