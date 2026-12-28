import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateLocationParam: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppTemplateLocationParam.TypeValue.location)
        public let type: ElevenLabs.WhatsAppTemplateLocationParam.TypeValue
        public var location: ElevenLabs.WhatsAppTemplateLocationParamDetails

        public init(location: ElevenLabs.WhatsAppTemplateLocationParamDetails) {
            self.location = location
            self.type = .location
        }

        private init(type: ElevenLabs.WhatsAppTemplateLocationParam.TypeValue, location: ElevenLabs.WhatsAppTemplateLocationParamDetails) {
            self.type = type
            self.location = location
        }
    }
}

extension ElevenLabs.WhatsAppTemplateLocationParam.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppTemplateLocationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case location
    }
}
