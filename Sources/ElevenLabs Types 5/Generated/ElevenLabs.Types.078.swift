public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerWorkspaceUsage: Hashable, Sendable, JSON.Coded {
        public var channels: [ElevenLabs.ResellerChannelUsage]
        public var llmTokens: [ElevenLabs.ResellerLLMTokenUsage]
        public var workspaceId: String
        public var businessName: String
        public var phoneNumbers: [String]
        public var receptionists: [ElevenLabs.ResellerReceptionistUsage]
        public var metadata: [String: String]?

        public init(
            channels: [ElevenLabs.ResellerChannelUsage],
            llmTokens: [ElevenLabs.ResellerLLMTokenUsage],
            workspaceId: String,
            businessName: String,
            phoneNumbers: [String],
            receptionists: [ElevenLabs.ResellerReceptionistUsage],
            metadata: [String: String]? = nil
        ) {
            self.channels = channels
            self.llmTokens = llmTokens
            self.workspaceId = workspaceId
            self.businessName = businessName
            self.phoneNumbers = phoneNumbers
            self.receptionists = receptionists
            self.metadata = metadata
        }
    }
}
