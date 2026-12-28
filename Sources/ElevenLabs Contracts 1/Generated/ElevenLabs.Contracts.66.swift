public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Run: Run.Interface, Sendable {
        public protocol Interface {
            func create(
                conversationId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/conversations"
        \.conversationId
        "analysis/evaluations/run"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var evaluationId: String
        public var scope: ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create.Scope?
        public var evaluatedAgentId: String?
        public var evaluatedBranchId: String?

        public init(
            evaluationId: String,
            scope: ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create.Scope? = nil,
            evaluatedAgentId: String? = nil,
            evaluatedBranchId: String? = nil
        ) {
            self.evaluationId = evaluationId
            self.scope = scope
            self.evaluatedAgentId = evaluatedAgentId
            self.evaluatedBranchId = evaluatedBranchId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation": .conversation
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversation: "conversation"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case agent
        case other(String)
    }
}
