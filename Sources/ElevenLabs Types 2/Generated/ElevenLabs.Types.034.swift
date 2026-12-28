import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioOutboundCallResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var message: String
        public var conversationId: String?
        @Named("callSid")
        public var callSid: String?

        public init(success: Bool, message: String, conversationId: String? = nil, callSid: String? = nil) {
            self.success = success
            self.message = message
            self.conversationId = conversationId
            self.callSid = callSid
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppOutboundCallResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var message: String
        public var conversationId: String?

        public init(success: Bool, message: String, conversationId: String? = nil) {
            self.success = success
            self.message = message
            self.conversationId = conversationId
        }
    }
}
