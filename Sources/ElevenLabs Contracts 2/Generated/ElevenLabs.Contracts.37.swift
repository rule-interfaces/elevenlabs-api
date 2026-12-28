public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var dashboard: ElevenLabsContracts2.V1.Convai.Settings.Dashboard { get }
            func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetConvAISettingsResponseModel
            func update(_ request: ElevenLabsContracts2.V1.Convai.Settings.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConvAISettingsResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Settings: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/settings"
    }
}

extension ElevenLabsContracts2.V1.Convai.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/settings"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Settings.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Settings {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var conversationInitiationClientDataWebhook: ElevenLabs.ConversationInitiationClientDataWebhook?
        public var webhooks: ElevenLabs.ConvAIWebhooks?
        public var canUseMcpServers: Bool?
        public var ragRetentionPeriodDays: Int64?
        public var conversationEmbeddingRetentionDays: Int64?
        public var defaultLivekitStack: ElevenLabsContracts2.V1.Convai.Settings.Request.Update.DefaultLivekitStack?
        public var userMemory: ElevenLabs.WorkspaceUserMemorySettings?

        public init(
            conversationInitiationClientDataWebhook: ElevenLabs.ConversationInitiationClientDataWebhook? = nil,
            webhooks: ElevenLabs.ConvAIWebhooks? = nil,
            canUseMcpServers: Bool? = nil,
            ragRetentionPeriodDays: Int64? = nil,
            conversationEmbeddingRetentionDays: Int64? = nil,
            defaultLivekitStack: ElevenLabsContracts2.V1.Convai.Settings.Request.Update.DefaultLivekitStack? = nil,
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

extension ElevenLabsContracts2.V1.Convai.Settings.Request.Update.DefaultLivekitStack {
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

extension ElevenLabsContracts2.V1.Convai.Settings.Request.Update {
    public enum DefaultLivekitStack: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case `static`
        case other(String)
    }
}
