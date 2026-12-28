public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerWelcomeEmailResponse: Hashable, Sendable, JSON.Coded {
        public var copy: ElevenLabs.ResellerWelcomeCopy
        public var isDefault: Bool
        public var language: ElevenLabs.ResellerWelcomeEmailResponse.Language
        public var allowedPlaceholders: [String]
        public var preview: ElevenLabs.WelcomeEmailPreview

        public init(
            copy: ElevenLabs.ResellerWelcomeCopy,
            isDefault: Bool,
            language: ElevenLabs.ResellerWelcomeEmailResponse.Language,
            allowedPlaceholders: [String],
            preview: ElevenLabs.WelcomeEmailPreview
        ) {
            self.copy = copy
            self.isDefault = isDefault
            self.language = language
            self.allowedPlaceholders = allowedPlaceholders
            self.preview = preview
        }
    }
}

extension ElevenLabs.ResellerWelcomeEmailResponse.Language {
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

extension ElevenLabs.ResellerWelcomeEmailResponse {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case ptBr
        case other(String)
    }
}
