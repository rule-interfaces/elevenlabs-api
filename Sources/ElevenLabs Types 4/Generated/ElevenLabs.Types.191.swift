public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateComponent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var format: String?
        public var text: String?
        public var buttons: [ElevenLabs.WhatsAppTemplateComponentButton]?

        public init(type: String, format: String? = nil, text: String? = nil, buttons: [ElevenLabs.WhatsAppTemplateComponentButton]? = nil) {
            self.type = type
            self.format = format
            self.text = text
            self.buttons = buttons
        }
    }
}
