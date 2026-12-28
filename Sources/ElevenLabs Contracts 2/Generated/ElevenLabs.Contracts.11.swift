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

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summaries: Summaries.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> [String: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Reply.Get]
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/knowledge-base/summaries"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Request.GetQuery.self).minimum(1, "document_ids") { $0.documentIds.count }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var documentIds: [String]

        public init(documentIds: [String]) {
            self.documentIds = documentIds
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries {
    public enum Reply {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case knowledgeBaseSummaryBatchSuccessfulResponseModel(ElevenLabs.KnowledgeBaseSummaryBatchSuccessfulResponseModel)
        indirect case batchFailureResponseModel(ElevenLabs.BatchFailureResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Reply.Get {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("failure") { return .batchFailureResponseModel(try ElevenLabs.BatchFailureResponseModel.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("success") {
                    return .knowledgeBaseSummaryBatchSuccessfulResponseModel(try ElevenLabs.KnowledgeBaseSummaryBatchSuccessfulResponseModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .knowledgeBaseSummaryBatchSuccessfulResponseModel(let value): try ElevenLabs.KnowledgeBaseSummaryBatchSuccessfulResponseModel.coder.json(value)
                case .batchFailureResponseModel(let value): try ElevenLabs.BatchFailureResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
