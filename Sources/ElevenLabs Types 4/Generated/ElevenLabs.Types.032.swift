public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConvAISettingsResponseModel: Hashable, Sendable, JSON.Coded {
        public var conversationInitiationClientDataWebhook: ElevenLabs.ConversationInitiationClientDataWebhook?
        public var webhooks: ElevenLabs.ConvAIWebhooks?
        public var canUseMcpServers: Bool?
        public var ragRetentionPeriodDays: Int64?
        public var conversationEmbeddingRetentionDays: Int64?
        public var defaultLivekitStack: ElevenLabs.GetConvAISettingsResponseModel.DefaultLivekitStack?
        public var userMemory: ElevenLabs.WorkspaceUserMemorySettings?

        public init(
            conversationInitiationClientDataWebhook: ElevenLabs.ConversationInitiationClientDataWebhook? = nil,
            webhooks: ElevenLabs.ConvAIWebhooks? = nil,
            canUseMcpServers: Bool? = nil,
            ragRetentionPeriodDays: Int64? = nil,
            conversationEmbeddingRetentionDays: Int64? = nil,
            defaultLivekitStack: ElevenLabs.GetConvAISettingsResponseModel.DefaultLivekitStack? = nil,
            userMemory: ElevenLabs.WorkspaceUserMemorySettings? = nil
        ) {
            self.conversationInitiationClientDataWebhook = conversationInitiationClientDataWebhook
            self.webhooks = webhooks
            self.canUseMcpServers = canUseMcpServers
            self.ragRetentionPeriodDays = ragRetentionPeriodDays
            self.conversationEmbeddingRetentionDays = conversationEmbeddingRetentionDays
            self.defaultLivekitStack = defaultLivekitStack
            self.userMemory = userMemory
        }
    }
}

extension ElevenLabs.GetConvAISettingsResponseModel.DefaultLivekitStack {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetConvAISettingsResponseModel {
    public enum DefaultLivekitStack: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case `static`
        case other(String)
    }
}
