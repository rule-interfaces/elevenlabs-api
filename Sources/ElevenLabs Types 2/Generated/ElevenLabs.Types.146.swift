import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppVoiceConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppVoiceConfig.Mode.voice)
        public let mode: ElevenLabs.WhatsAppVoiceConfig.Mode
        public var whatsappCallPermissionRequestTemplateName: String
        public var whatsappCallPermissionRequestTemplateLanguageCode: String

        public init(whatsappCallPermissionRequestTemplateName: String, whatsappCallPermissionRequestTemplateLanguageCode: String) {
            self.whatsappCallPermissionRequestTemplateName = whatsappCallPermissionRequestTemplateName
            self.whatsappCallPermissionRequestTemplateLanguageCode = whatsappCallPermissionRequestTemplateLanguageCode
            self.mode = .voice
        }

        private init(mode: ElevenLabs.WhatsAppVoiceConfig.Mode, whatsappCallPermissionRequestTemplateName: String, whatsappCallPermissionRequestTemplateLanguageCode: String) {
            self.mode = mode
            self.whatsappCallPermissionRequestTemplateName = whatsappCallPermissionRequestTemplateName
            self.whatsappCallPermissionRequestTemplateLanguageCode = whatsappCallPermissionRequestTemplateLanguageCode
        }
    }
}

extension ElevenLabs.WhatsAppVoiceConfig.Mode {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppVoiceConfig {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voice
    }
}
