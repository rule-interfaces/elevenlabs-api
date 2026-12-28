public import Byte
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Voices.Pvc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Captcha: Captcha.Interface, Sendable {
        public protocol Interface {
            func get(voiceId: String) async throws(ElevenLabs.Failure) -> [Byte]
            func create(voiceId: String, _ request: ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.VerifyPVCVoiceCaptchaResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Captcha: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/voices/pvc"
        \.voiceId
        "captcha"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/png"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "image", subtype: "png"), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/pvc"
        \.voiceId
        "captcha"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Captcha {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var recording: HTTP.Body.Multipart.File

        public init(recording: HTTP.Body.Multipart.File) {
            self.recording = recording
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let recording = files["recording"]?.first else { return nil }
        self.init(recording: recording)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["recording"] = [recording]
        return parts
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
