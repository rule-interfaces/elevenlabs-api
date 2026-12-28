import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlainPlatformMetadata: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PlainPlatformMetadata.ConversationInitiationSource.plainIntegration)
        public let conversationInitiationSource: ElevenLabs.PlainPlatformMetadata.ConversationInitiationSource
        public var threadId: String
        public var workspaceId: String

        public init(threadId: String, workspaceId: String) {
            self.threadId = threadId
            self.workspaceId = workspaceId
            self.conversationInitiationSource = .plainIntegration
        }

        private init(conversationInitiationSource: ElevenLabs.PlainPlatformMetadata.ConversationInitiationSource, threadId: String, workspaceId: String) {
            self.conversationInitiationSource = conversationInitiationSource
            self.threadId = threadId
            self.workspaceId = workspaceId
        }
    }
}

extension ElevenLabs.PlainPlatformMetadata.ConversationInitiationSource {
    public var description: String { rawValue }
}

extension ElevenLabs.PlainPlatformMetadata {
    public enum ConversationInitiationSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plainIntegration = "plain_integration"
    }
}
