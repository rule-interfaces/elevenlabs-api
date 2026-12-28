public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookHMACSettings: Hashable, Sendable, JSON.Coded {
        public let authType: ElevenLabs.WebhookHMACSettings.AuthType
        public var name: String
        public var webhookUrl: String
        public var requestHeaders: [String: String]?
        public var logRedactedFields: [String]?

        public init(name: String, webhookUrl: String, requestHeaders: [String: String]? = nil, logRedactedFields: [String]? = nil) {
            self.name = name
            self.webhookUrl = webhookUrl
            self.requestHeaders = requestHeaders
            self.logRedactedFields = logRedactedFields
            self.authType = .hmac
        }

        private init(authType: ElevenLabs.WebhookHMACSettings.AuthType, name: String, webhookUrl: String, requestHeaders: [String: String]?, logRedactedFields: [String]?) {
            self.authType = authType
            self.name = name
            self.webhookUrl = webhookUrl
            self.requestHeaders = requestHeaders
            self.logRedactedFields = logRedactedFields
        }
    }
}

extension ElevenLabs.WebhookHMACSettings.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.WebhookHMACSettings {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hmac
    }
}
