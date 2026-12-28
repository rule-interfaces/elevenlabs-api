public import ElevenLabs_Types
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

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func create(_ query: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWelcomeEmailResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/reseller/welcome-email/reset"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var language: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery.Language?

        public init(language: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery.Language? = nil) {
            self.language = language
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery.Language {
    public var description: String { rawValue }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery {
    public enum Language: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case en
        case ptBr = "pt-br"
    }
}
