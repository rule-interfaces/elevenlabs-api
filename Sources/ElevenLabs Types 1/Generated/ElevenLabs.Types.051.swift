public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCallWhatsAppParams: Hashable, Sendable, JSON.Coded {
        public var whatsappCallPermissionRequestTemplateName: String
        public var whatsappCallPermissionRequestTemplateLanguageCode: String
        public var whatsappPhoneNumberId: String?

        public init(whatsappCallPermissionRequestTemplateName: String, whatsappCallPermissionRequestTemplateLanguageCode: String, whatsappPhoneNumberId: String? = nil) {
            self.whatsappCallPermissionRequestTemplateName = whatsappCallPermissionRequestTemplateName
            self.whatsappCallPermissionRequestTemplateLanguageCode = whatsappCallPermissionRequestTemplateLanguageCode
            self.whatsappPhoneNumberId = whatsappPhoneNumberId
        }
    }
}
