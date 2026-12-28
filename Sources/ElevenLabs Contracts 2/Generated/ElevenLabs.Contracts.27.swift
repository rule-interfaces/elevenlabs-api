public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkDelete: BulkDelete.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Request.Create
            ) async throws(ElevenLabs.Failure) -> [String: ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Reply.Create]
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/bulk-delete"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var documentIds: [String]
        public var force: Bool?

        public init(documentIds: [String], force: Bool? = nil) {
            self.documentIds = documentIds
            self.force = force
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete {
    public enum Reply {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case knowledgeBaseBulkDeleteSuccessfulResponseModel(ElevenLabs.KnowledgeBaseBulkDeleteSuccessfulResponseModel)
        indirect case batchFailureResponseModel(ElevenLabs.BatchFailureResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Reply.Create {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("failure") { return .batchFailureResponseModel(try ElevenLabs.BatchFailureResponseModel.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("success") {
                    return .knowledgeBaseBulkDeleteSuccessfulResponseModel(try ElevenLabs.KnowledgeBaseBulkDeleteSuccessfulResponseModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .knowledgeBaseBulkDeleteSuccessfulResponseModel(let value): try ElevenLabs.KnowledgeBaseBulkDeleteSuccessfulResponseModel.coder.json(value)
                case .batchFailureResponseModel(let value): try ElevenLabs.BatchFailureResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
