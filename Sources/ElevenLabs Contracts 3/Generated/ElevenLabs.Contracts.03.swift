public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            var audio: ElevenLabsContracts3.V1.History.Audio { get }
            var download: ElevenLabsContracts3.V1.History.Download { get }
            func list(_ query: ElevenLabsContracts3.V1.History.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetSpeechHistoryResponseModel
            func get(historyItemId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeechHistoryItemResponseModel
            func delete(historyItemId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteHistoryItemResponse
        }
    }
}

extension ElevenLabsContracts3.V1.History: HTTP.Interface {}

extension ElevenLabsContracts3.V1.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/history"
        HTTP.Query.form(ElevenLabsContracts3.V1.History.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts3.V1.History.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/history"
        \.historyItemId
    }
}

extension ElevenLabsContracts3.V1.History.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/history"
        \.historyItemId
    }
}

extension ElevenLabsContracts3.V1.History {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var startAfterHistoryItemId: String?
        public var voiceId: String?
        public var modelId: String?
        public var dateBeforeUnix: Int64?
        public var dateAfterUnix: Int64?
        public var sortDirection: ElevenLabsContracts3.V1.History.Request.ListQuery.SortDirection?
        public var search: String?
        public var source: ElevenLabsContracts3.V1.History.Request.ListQuery.Source?
        public var sources: [ElevenLabsContracts3.V1.History.Request.ListQuery.Sources]?

        public init(
            pageSize: Int64? = nil,
            startAfterHistoryItemId: String? = nil,
            voiceId: String? = nil,
            modelId: String? = nil,
            dateBeforeUnix: Int64? = nil,
            dateAfterUnix: Int64? = nil,
            sortDirection: ElevenLabsContracts3.V1.History.Request.ListQuery.SortDirection? = nil,
            search: String? = nil,
            source: ElevenLabsContracts3.V1.History.Request.ListQuery.Source? = nil,
            sources: [ElevenLabsContracts3.V1.History.Request.ListQuery.Sources]? = nil
        ) {
            self.pageSize = pageSize
            self.startAfterHistoryItemId = startAfterHistoryItemId
            self.voiceId = voiceId
            self.modelId = modelId
            self.dateBeforeUnix = dateBeforeUnix
            self.dateAfterUnix = dateAfterUnix
            self.sortDirection = sortDirection
            self.search = search
            self.source = source
            self.sources = sources
        }
    }
}

extension ElevenLabsContracts3.V1.History.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.History.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.History.Request.ListQuery.Sources {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.History.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElevenLabsContracts3.V1.History.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tts = "TTS"
        case sts = "STS"
        case flows = "Flows"
    }
}

extension ElevenLabsContracts3.V1.History.Request.ListQuery {
    public enum Sources: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tts = "TTS"
        case sts = "STS"
        case flows = "Flows"
    }
}
