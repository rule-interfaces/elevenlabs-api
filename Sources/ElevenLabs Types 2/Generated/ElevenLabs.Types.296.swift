import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackPlatformMetadata: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SlackPlatformMetadata.ConversationInitiationSource.slackIntegration)
        public let conversationInitiationSource: ElevenLabs.SlackPlatformMetadata.ConversationInitiationSource
        public var channelId: String
        public var threadTs: String
        public var slackUserId: String
        public var teamId: String
        public var triggerMessageTs: String
        public var channelType: String?

        public init(channelId: String, threadTs: String, slackUserId: String, teamId: String, triggerMessageTs: String, channelType: String? = nil) {
            self.channelId = channelId
            self.threadTs = threadTs
            self.slackUserId = slackUserId
            self.teamId = teamId
            self.triggerMessageTs = triggerMessageTs
            self.channelType = channelType
            self.conversationInitiationSource = .slackIntegration
        }

        private init(
            conversationInitiationSource: ElevenLabs.SlackPlatformMetadata.ConversationInitiationSource,
            channelId: String,
            threadTs: String,
            slackUserId: String,
            teamId: String,
            triggerMessageTs: String,
            channelType: String?
        ) {
            self.conversationInitiationSource = conversationInitiationSource
            self.channelId = channelId
            self.threadTs = threadTs
            self.slackUserId = slackUserId
            self.teamId = teamId
            self.triggerMessageTs = triggerMessageTs
            self.channelType = channelType
        }
    }
}

extension ElevenLabs.SlackPlatformMetadata.ConversationInitiationSource {
    public var description: String { rawValue }
}

extension ElevenLabs.SlackPlatformMetadata {
    public enum ConversationInitiationSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slackIntegration = "slack_integration"
    }
}
