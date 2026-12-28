import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateButtonComponentParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppTemplateButtonComponentParams.TypeValue.button)
        public let type: ElevenLabs.WhatsAppTemplateButtonComponentParams.TypeValue
        public var parameters: [ElevenLabs.WhatsAppTemplateTextParam]
        public var index: Int64
        public var subType: String

        public init(parameters: [ElevenLabs.WhatsAppTemplateTextParam], index: Int64, subType: String) {
            self.parameters = parameters
            self.index = index
            self.subType = subType
            self.type = .button
        }

        private init(type: ElevenLabs.WhatsAppTemplateButtonComponentParams.TypeValue, parameters: [ElevenLabs.WhatsAppTemplateTextParam], index: Int64, subType: String) {
            self.type = type
            self.parameters = parameters
            self.index = index
            self.subType = subType
        }
    }
}

extension ElevenLabs.WhatsAppTemplateButtonComponentParams.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppTemplateButtonComponentParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case button
    }
}
