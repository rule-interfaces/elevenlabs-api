public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertingIntegrationNotifierResponse: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var type: String?
        public var integrationType: ElevenLabs.AlertingIntegrationNotifierResponse.IntegrationType?
        public var channelId: String?

        public init(connectionId: String, type: String? = nil, integrationType: ElevenLabs.AlertingIntegrationNotifierResponse.IntegrationType? = nil, channelId: String? = nil) {
            self.connectionId = connectionId
            self.type = type
            self.integrationType = integrationType
            self.channelId = channelId
        }
    }
}

extension ElevenLabs.AlertingIntegrationNotifierResponse.IntegrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pagerduty": .pagerduty
            case "slack": .slack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pagerduty: "pagerduty"
        case .slack: "slack"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AlertingIntegrationNotifierResponse {
    public enum IntegrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pagerduty
        case slack
        case other(String)
    }
}
