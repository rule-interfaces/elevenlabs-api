public import Byte
public import ElevenLabs_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.History {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts3.V1.History.Download.Request.Create) async throws(ElevenLabs.Failure) -> [Byte]
        }
    }
}

extension ElevenLabsContracts3.V1.History.Download: HTTP.Interface {}

extension ElevenLabsContracts3.V1.History.Download.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/history/download"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/zip"))
        HTTP.Body.json(ElevenLabsContracts3.V1.History.Download.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "zip"), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts3.V1.History.Download {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.History.Download.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var historyItemIds: [String]
        public var outputFormat: String?

        public init(historyItemIds: [String], outputFormat: String? = nil) {
            self.historyItemIds = historyItemIds
            self.outputFormat = outputFormat
        }
    }
}
