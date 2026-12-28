import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateBodyComponentParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppTemplateBodyComponentParams.TypeValue.body)
        public let type: ElevenLabs.WhatsAppTemplateBodyComponentParams.TypeValue
        public var parameters: [ElevenLabs.WhatsAppTemplateTextParam]

        public init(parameters: [ElevenLabs.WhatsAppTemplateTextParam]) {
            self.parameters = parameters
            self.type = .body
        }

        private init(type: ElevenLabs.WhatsAppTemplateBodyComponentParams.TypeValue, parameters: [ElevenLabs.WhatsAppTemplateTextParam]) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension ElevenLabs.WhatsAppTemplateBodyComponentParams.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppTemplateBodyComponentParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case body
    }
}
