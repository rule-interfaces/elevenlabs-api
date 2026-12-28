public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnalysisItems: AnalysisItems.Interface, Sendable {
        public protocol Interface {
            var attachments: ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments { get }
            var versions: ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions { get }
            var dependentAgents: ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents { get }
            func list(_ query: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemsResponseModel
            func create(_ request: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.CreateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemResponseModel
            func get(analysisItemId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemResponseModel
            func update(analysisItemId: String, _ request: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.UpdateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemResponseModel
            func delete(analysisItemId: String, _ query: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.DeleteQuery) async throws(ElevenLabs.Failure) -> JSON
            func copy(analysisItemId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/analysis-items"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.self).minimum(1, "analysis_item_ids") { $0.analysisItemIds?.count }
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/analysis-items"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.CreateBody.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/analysis-items"
        \.analysisItemId
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/analysis-items"
        \.analysisItemId
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.UpdateBody.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/analysis-items"
        \.analysisItemId
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.DeleteQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/analysis-items"
        \.analysisItemId
        "copy"
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var pageSize: Int64?
        public var kind: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.Kind?
        public var analysisItemIds: [String]?
        public var createdByUserId: String?
        public var sortDirection: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.SortDirection?
        public var cursor: String?

        public init(
            search: String? = nil,
            pageSize: Int64? = nil,
            kind: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.Kind? = nil,
            analysisItemIds: [String]? = nil,
            createdByUserId: String? = nil,
            sortDirection: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.SortDirection? = nil,
            cursor: String? = nil
        ) {
            self.search = search
            self.pageSize = pageSize
            self.kind = kind
            self.analysisItemIds = analysisItemIds
            self.createdByUserId = createdByUserId
            self.sortDirection = sortDirection
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case userEvaluationAnalysisItem(ElevenLabs.UserEvaluationAnalysisItem)
        indirect case userDataCollectionAnalysisItemInput(ElevenLabs.UserDataCollectionAnalysisItemInput)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case userEvaluationAnalysisItem(ElevenLabs.UserEvaluationAnalysisItem)
        indirect case userDataCollectionAnalysisItemInput(ElevenLabs.UserDataCollectionAnalysisItemInput)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case evaluation
        case dataCollection = "data_collection"
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.CreateBody {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source"] == .string("user") && json["kind"] == .string("evaluation") {
                    return .userEvaluationAnalysisItem(try ElevenLabs.UserEvaluationAnalysisItem.coder.parse(json: json))
                }
                if json.isObject && json["source"] == .string("user") && json["kind"] == .string("data_collection") {
                    return .userDataCollectionAnalysisItemInput(try ElevenLabs.UserDataCollectionAnalysisItemInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userEvaluationAnalysisItem(let value): try ElevenLabs.UserEvaluationAnalysisItem.coder.json(value)
                case .userDataCollectionAnalysisItemInput(let value): try ElevenLabs.UserDataCollectionAnalysisItemInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.UpdateBody {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source"] == .string("user") && json["kind"] == .string("evaluation") {
                    return .userEvaluationAnalysisItem(try ElevenLabs.UserEvaluationAnalysisItem.coder.parse(json: json))
                }
                if json.isObject && json["source"] == .string("user") && json["kind"] == .string("data_collection") {
                    return .userDataCollectionAnalysisItemInput(try ElevenLabs.UserDataCollectionAnalysisItemInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userEvaluationAnalysisItem(let value): try ElevenLabs.UserEvaluationAnalysisItem.coder.json(value)
                case .userDataCollectionAnalysisItemInput(let value): try ElevenLabs.UserDataCollectionAnalysisItemInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
