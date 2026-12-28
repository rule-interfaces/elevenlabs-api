public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.AudioIsolation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts3.V1.AudioIsolation.History.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAudioIsolationHistoryResponseModel
            func delete(historyItemId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.History: HTTP.Interface {}

extension ElevenLabsContracts3.V1.AudioIsolation.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/audio-isolation/history"
        HTTP.Query.form(ElevenLabsContracts3.V1.AudioIsolation.History.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.History.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/audio-isolation/history"
        \.historyItemId
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.History {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.AudioIsolation.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var page: Int64?
        public var search: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, search: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.search = search
        }
    }
}
