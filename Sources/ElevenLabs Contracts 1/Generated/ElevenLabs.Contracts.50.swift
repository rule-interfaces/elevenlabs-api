public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.AgentTesting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summaries: Summaries.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestsSummariesByIdsResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agent-testing/summaries"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var testIds: [String]

        public init(testIds: [String]) {
            self.testIds = testIds
        }
    }
}
