public import Coder
import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.KnowledgeSources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Urls: Urls.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionKnowledgeSource
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/knowledge-sources/urls"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var crawlEntireSite: Bool?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, crawlEntireSite: Bool? = nil) {
            self.url = url
            self.crawlEntireSite = crawlEntireSite
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
