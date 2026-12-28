import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateImageParam: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppTemplateImageParam.TypeValue.image)
        public let type: ElevenLabs.WhatsAppTemplateImageParam.TypeValue
        public var image: ElevenLabs.WhatsAppTemplateImageParamDetails

        public init(image: ElevenLabs.WhatsAppTemplateImageParamDetails) {
            self.image = image
            self.type = .image
        }

        private init(type: ElevenLabs.WhatsAppTemplateImageParam.TypeValue, image: ElevenLabs.WhatsAppTemplateImageParamDetails) {
            self.type = type
            self.image = image
        }
    }
}

extension ElevenLabs.WhatsAppTemplateImageParam.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppTemplateImageParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
