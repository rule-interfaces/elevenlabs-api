public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DependentAgents: DependentAgents.Interface, Sendable {
        public protocol Interface {
            func get(
                documentationId: String,
                _ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel
            func create(
                _ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery,
                _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/knowledge-base/crawl/{}")
        "v1/convai/knowledge-base"
        \.documentationId
        "dependent-agents"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/dependent-agents"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery.self)
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var dependentType: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery.DependentType?
        public var pageSize: Int64?
        public var cursor: String?

        public init(dependentType: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery.DependentType? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.dependentType = dependentType
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var dependentType: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery.DependentType?
        public var pageSize: Int64?
        public var cursor: String?

        public init(dependentType: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery.DependentType? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.dependentType = dependentType
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var documentIds: [String]

        public init(documentIds: [String]) {
            self.documentIds = documentIds
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery.DependentType {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery {
    public enum DependentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case direct
        case transitive
        case all
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery.DependentType {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery {
    public enum DependentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case direct
        case transitive
        case all
    }
}
