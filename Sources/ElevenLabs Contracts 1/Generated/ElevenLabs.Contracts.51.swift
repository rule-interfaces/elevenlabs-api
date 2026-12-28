public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentTesting: AgentTesting.Interface, Sendable {
        public protocol Interface {
            var create: ElevenLabsContracts1.V1.Convai.AgentTesting.Create { get }
            var folders: ElevenLabsContracts1.V1.Convai.AgentTesting.Folders { get }
            var bulkMove: ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove { get }
            var summaries: ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries { get }
            func get(testId: String) async throws(ElevenLabs.Failure) -> ElevenLabsContracts1.V1.Convai.AgentTesting.Reply.Get
            func replace(
                testId: String,
                _ request: ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ReplaceBody
            ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts1.V1.Convai.AgentTesting.Reply.Replace
            func delete(testId: String) async throws(ElevenLabs.Failure) -> JSON
            func list(_ query: ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestsPageResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agent-testing"
        \.testId
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/convai/agent-testing"
        \.testId
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ReplaceBody.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/agent-testing"
        \.testId
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agent-testing"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case updateResponseUnitTestRequest(ElevenLabs.UpdateResponseUnitTestRequest)
        indirect case updateToolCallUnitTestRequest(ElevenLabs.UpdateToolCallUnitTestRequest)
        indirect case updateSimulationTestRequest(ElevenLabs.UpdateSimulationTestRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var search: String?
        public var parentFolderId: String?
        public var types: [ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.Types]?
        public var includeFolders: Bool?
        public var sortMode: ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SortMode?
        public var sharingMode: ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SharingMode?
        public var createdByUserId: String?

        public init(
            cursor: String? = nil,
            pageSize: Int64? = nil,
            search: String? = nil,
            parentFolderId: String? = nil,
            types: [ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.Types]? = nil,
            includeFolders: Bool? = nil,
            sortMode: ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SortMode? = nil,
            sharingMode: ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SharingMode? = nil,
            createdByUserId: String? = nil
        ) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.search = search
            self.parentFolderId = parentFolderId
            self.types = types
            self.includeFolders = includeFolders
            self.sortMode = sortMode
            self.sharingMode = sharingMode
            self.createdByUserId = createdByUserId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting {
    public enum Reply {}
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case getResponseUnitTestResponseModel(ElevenLabs.GetResponseUnitTestResponseModel)
        indirect case getToolCallUnitTestResponseModel(ElevenLabs.GetToolCallUnitTestResponseModel)
        indirect case getSimulationTestResponseModel(ElevenLabs.GetSimulationTestResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
        indirect case getResponseUnitTestResponseModel(ElevenLabs.GetResponseUnitTestResponseModel)
        indirect case getToolCallUnitTestResponseModel(ElevenLabs.GetToolCallUnitTestResponseModel)
        indirect case getSimulationTestResponseModel(ElevenLabs.GetSimulationTestResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Reply.Get {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .getResponseUnitTestResponseModel(try ElevenLabs.GetResponseUnitTestResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool") { return .getToolCallUnitTestResponseModel(try ElevenLabs.GetToolCallUnitTestResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("simulation") { return .getSimulationTestResponseModel(try ElevenLabs.GetSimulationTestResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getResponseUnitTestResponseModel(let value): try ElevenLabs.GetResponseUnitTestResponseModel.coder.json(value)
                case .getToolCallUnitTestResponseModel(let value): try ElevenLabs.GetToolCallUnitTestResponseModel.coder.json(value)
                case .getSimulationTestResponseModel(let value): try ElevenLabs.GetSimulationTestResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ReplaceBody {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .updateResponseUnitTestRequest(try ElevenLabs.UpdateResponseUnitTestRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool") { return .updateToolCallUnitTestRequest(try ElevenLabs.UpdateToolCallUnitTestRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("simulation") { return .updateSimulationTestRequest(try ElevenLabs.UpdateSimulationTestRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateResponseUnitTestRequest(let value): try ElevenLabs.UpdateResponseUnitTestRequest.coder.json(value)
                case .updateToolCallUnitTestRequest(let value): try ElevenLabs.UpdateToolCallUnitTestRequest.coder.json(value)
                case .updateSimulationTestRequest(let value): try ElevenLabs.UpdateSimulationTestRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Reply.Replace {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .getResponseUnitTestResponseModel(try ElevenLabs.GetResponseUnitTestResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool") { return .getToolCallUnitTestResponseModel(try ElevenLabs.GetToolCallUnitTestResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("simulation") { return .getSimulationTestResponseModel(try ElevenLabs.GetSimulationTestResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getResponseUnitTestResponseModel(let value): try ElevenLabs.GetResponseUnitTestResponseModel.coder.json(value)
                case .getToolCallUnitTestResponseModel(let value): try ElevenLabs.GetToolCallUnitTestResponseModel.coder.json(value)
                case .getSimulationTestResponseModel(let value): try ElevenLabs.GetSimulationTestResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.Types {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SortMode {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SharingMode {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery {
    public enum Types: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case llm
        case tool
        case simulation
        case folder
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery {
    public enum SortMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case foldersFirst = "folders_first"
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery {
    public enum SharingMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case sharedWithMe = "shared_with_me"
    }
}
