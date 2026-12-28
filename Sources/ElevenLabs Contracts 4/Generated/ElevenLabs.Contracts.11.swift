import Coder_Macros
public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts4.V1.PronunciationDictionaries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(
                dictionaryId: String,
                versionId: String
            ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply.GetHeaders, String>
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Download: HTTP.Interface {}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/pronunciation-dictionaries"
        \.dictionaryId
        \.versionId
        "download"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply.GetHeaders>, HTTP.Reply.Text>,
            ElevenLabs.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply.GetHeaders.self), HTTP.Reply.Text()), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Download {
    public enum Reply {}
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply.GetHeaders {
    public static var names: [String] { ["Content-Disposition"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentDisposition: values.contentDisposition)
    }

    public var values: Values { .init(contentDisposition: contentDisposition) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Disposition")
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}
