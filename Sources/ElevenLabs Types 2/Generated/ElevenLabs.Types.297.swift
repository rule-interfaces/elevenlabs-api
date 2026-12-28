public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppRecipient: Hashable, Sendable, JSON.Coded {
        public var phone: String?
        public var bsuid: String?

        public init(phone: String? = nil, bsuid: String? = nil) {
            self.phone = phone
            self.bsuid = bsuid
        }
    }
}
