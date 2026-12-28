public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateComponentButton: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String?
        public var url: String?

        public init(type: String, text: String? = nil, url: String? = nil) {
            self.type = type
            self.text = text
            self.url = url
        }
    }
}
