public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.Reseller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailBranding: EmailBranding.Interface, Sendable {
        public protocol Interface {
            func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerEmailBranding
            func replace(_ request: ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerEmailBranding
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/email-branding"
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/reseller/email-branding"
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var brandColor: String?
        public var buttonTextColor: String?
        public var language: ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace.Language?

        public init(brandColor: String? = nil, buttonTextColor: String? = nil, language: ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace.Language? = nil) {
            self.brandColor = brandColor
            self.buttonTextColor = buttonTextColor
            self.language = language
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en": .en
            case "pt-br": .ptBr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .en: "en"
        case .ptBr: "pt-br"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case ptBr
        case other(String)
    }
}
