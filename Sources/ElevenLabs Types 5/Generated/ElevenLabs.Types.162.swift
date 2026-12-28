import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppMessageConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppMessageConfig.Mode.message)
        public let mode: ElevenLabs.WhatsAppMessageConfig.Mode
        public var template: ElevenLabs.WhatsAppTemplate

        public init(template: ElevenLabs.WhatsAppTemplate) {
            self.template = template
            self.mode = .message
        }

        private init(mode: ElevenLabs.WhatsAppMessageConfig.Mode, template: ElevenLabs.WhatsAppTemplate) {
            self.mode = mode
            self.template = template
        }
    }
}

extension ElevenLabs.WhatsAppMessageConfig.Mode {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppMessageConfig {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}
