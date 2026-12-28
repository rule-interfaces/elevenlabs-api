import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZendeskPlatformMetadata: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ZendeskPlatformMetadata.ConversationInitiationSource.zendeskIntegration)
        public let conversationInitiationSource: ElevenLabs.ZendeskPlatformMetadata.ConversationInitiationSource
        public var ticketId: String

        public init(ticketId: String) {
            self.ticketId = ticketId
            self.conversationInitiationSource = .zendeskIntegration
        }

        private init(conversationInitiationSource: ElevenLabs.ZendeskPlatformMetadata.ConversationInitiationSource, ticketId: String) {
            self.conversationInitiationSource = conversationInitiationSource
            self.ticketId = ticketId
        }
    }
}

extension ElevenLabs.ZendeskPlatformMetadata.ConversationInitiationSource {
    public var description: String { rawValue }
}

extension ElevenLabs.ZendeskPlatformMetadata {
    public enum ConversationInitiationSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zendeskIntegration = "zendesk_integration"
    }
}
