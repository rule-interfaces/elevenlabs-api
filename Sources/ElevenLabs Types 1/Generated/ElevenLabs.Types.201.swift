public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertingIntegrationNotifier: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var type: String?
        public var integrationType: ElevenLabs.AlertingIntegrationNotifier.IntegrationType?
        public var channelId: String?

        public init(connectionId: String, type: String? = nil, integrationType: ElevenLabs.AlertingIntegrationNotifier.IntegrationType? = nil, channelId: String? = nil) {
            self.connectionId = connectionId
            self.type = type
            self.integrationType = integrationType
            self.channelId = channelId
        }
    }
}

extension ElevenLabs.AlertingIntegrationNotifier.IntegrationType {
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

extension ElevenLabs.AlertingIntegrationNotifier {
    public enum IntegrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pagerduty
        case slack
        case other(String)
    }
}
