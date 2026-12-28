public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SayNodeLiteralMessageOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.SayNodeLiteralMessageOutput.TypeValue
        public var text: String
        public var textTranslations: [String: ElevenLabs.TranslatedString]

        public init(text: String, textTranslations: [String: ElevenLabs.TranslatedString]) {
            self.text = text
            self.textTranslations = textTranslations
            self.type = .literal
        }

        private init(type: ElevenLabs.SayNodeLiteralMessageOutput.TypeValue, text: String, textTranslations: [String: ElevenLabs.TranslatedString]) {
            self.type = type
            self.text = text
            self.textTranslations = textTranslations
        }
    }
}

extension ElevenLabs.SayNodeLiteralMessageOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SayNodeLiteralMessageOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case literal
    }
}
