public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summaries: Summaries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElevenLabsContracts1.V1.Convai.Agents.Summaries.Request.GetQuery) async throws(ElevenLabs.Failure) -> [String: ElevenLabsContracts1.V1.Convai.Agents.Summaries.Reply.Get]
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Summaries: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Summaries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents/summaries"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Summaries.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Summaries {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Summaries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var agentIds: [String]

        public init(agentIds: [String]) {
            self.agentIds = agentIds
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Summaries {
    public enum Reply {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Summaries.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case agentSummaryBatchSuccessfulResponseModel(ElevenLabs.AgentSummaryBatchSuccessfulResponseModel)
        indirect case batchFailureResponseModel(ElevenLabs.BatchFailureResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Summaries.Reply.Get {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("failure") { return .batchFailureResponseModel(try ElevenLabs.BatchFailureResponseModel.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("success") {
                    return .agentSummaryBatchSuccessfulResponseModel(try ElevenLabs.AgentSummaryBatchSuccessfulResponseModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .agentSummaryBatchSuccessfulResponseModel(let value): try ElevenLabs.AgentSummaryBatchSuccessfulResponseModel.coder.json(value)
                case .batchFailureResponseModel(let value): try ElevenLabs.BatchFailureResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
