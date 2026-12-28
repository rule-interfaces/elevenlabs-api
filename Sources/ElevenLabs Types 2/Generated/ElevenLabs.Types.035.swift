public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppOutboundMessageResponse: Hashable, Sendable, JSON.Coded {
        public var conversationId: String

        public init(conversationId: String) {
            self.conversationId = conversationId
        }
    }
}
