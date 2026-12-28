import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SayNodeLiteralMessageInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SayNodeLiteralMessageInput.TypeValue.literal)
        public let type: ElevenLabs.SayNodeLiteralMessageInput.TypeValue
        public var text: String
        public var textTranslations: [String: ElevenLabs.TranslatedString]?

        public init(text: String, textTranslations: [String: ElevenLabs.TranslatedString]? = nil) {
            self.text = text
            self.textTranslations = textTranslations
            self.type = .literal
        }

        private init(type: ElevenLabs.SayNodeLiteralMessageInput.TypeValue, text: String, textTranslations: [String: ElevenLabs.TranslatedString]?) {
            self.type = type
            self.text = text
            self.textTranslations = textTranslations
        }
    }
}

extension ElevenLabs.SayNodeLiteralMessageInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SayNodeLiteralMessageInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case literal
    }
}
