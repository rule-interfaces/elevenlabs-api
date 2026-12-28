public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerEmailBranding: Hashable, Sendable, JSON.Coded {
        public var brandColor: String?
        public var buttonTextColor: String?
        public var language: ElevenLabs.ResellerEmailBranding.Language?

        public init(brandColor: String? = nil, buttonTextColor: String? = nil, language: ElevenLabs.ResellerEmailBranding.Language? = nil) {
            self.brandColor = brandColor
            self.buttonTextColor = buttonTextColor
            self.language = language
        }
    }
}

extension ElevenLabs.ResellerEmailBranding.Language {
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

extension ElevenLabs.ResellerEmailBranding {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case ptBr
        case other(String)
    }
}
