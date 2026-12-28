import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSignedUrlResponseModel: Hashable, Sendable, JSON.Coded {
        public var signedUrl: String

        public init(signedUrl: String) {
            self.signedUrl = signedUrl
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExotelOutboundCallResponse: Hashable, Sendable, JSON.Coded {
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
