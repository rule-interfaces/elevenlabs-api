public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var language: String
        public var components: [ElevenLabs.WhatsAppTemplateComponent]
        public var parameterFormat: ElevenLabs.WhatsAppTemplate.ParameterFormat?
        public var category: String?

        public init(name: String, language: String, components: [ElevenLabs.WhatsAppTemplateComponent], parameterFormat: ElevenLabs.WhatsAppTemplate.ParameterFormat? = nil, category: String? = nil) {
            self.name = name
            self.language = language
            self.components = components
            self.parameterFormat = parameterFormat
            self.category = category
        }
    }
}

extension ElevenLabs.WhatsAppTemplate.ParameterFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POSITIONAL": .positional
            case "NAMED": .named
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .positional: "POSITIONAL"
        case .named: "NAMED"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WhatsAppTemplate {
    public enum ParameterFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case positional
        case named
        case other(String)
    }
}
