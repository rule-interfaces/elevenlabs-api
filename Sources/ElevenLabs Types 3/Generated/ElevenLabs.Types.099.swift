import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitWhatsAppMessageConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SubmitWhatsAppMessageConfig.Mode.message)
        public let mode: ElevenLabs.SubmitWhatsAppMessageConfig.Mode
        public var template: ElevenLabs.SubmitWhatsAppTemplateRef

        public init(template: ElevenLabs.SubmitWhatsAppTemplateRef) {
            self.template = template
            self.mode = .message
        }

        private init(mode: ElevenLabs.SubmitWhatsAppMessageConfig.Mode, template: ElevenLabs.SubmitWhatsAppTemplateRef) {
            self.mode = mode
            self.template = template
        }
    }
}

extension ElevenLabs.SubmitWhatsAppMessageConfig.Mode {
    public var description: String { rawValue }
}

extension ElevenLabs.SubmitWhatsAppMessageConfig {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}
