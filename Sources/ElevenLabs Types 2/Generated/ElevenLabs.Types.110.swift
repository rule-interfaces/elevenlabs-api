import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateTextParam: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppTemplateTextParam.TypeValue.text)
        public let type: ElevenLabs.WhatsAppTemplateTextParam.TypeValue
        public var text: String
        public var parameterName: String?

        public init(text: String, parameterName: String? = nil) {
            self.text = text
            self.parameterName = parameterName
            self.type = .text
        }

        private init(type: ElevenLabs.WhatsAppTemplateTextParam.TypeValue, text: String, parameterName: String?) {
            self.type = type
            self.text = text
            self.parameterName = parameterName
        }
    }
}

extension ElevenLabs.WhatsAppTemplateTextParam.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppTemplateTextParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
