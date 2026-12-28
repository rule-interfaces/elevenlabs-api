public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertingSettings: Hashable, Sendable, JSON.Coded {
        public var monitorConfigs: [String: ElevenLabs.AlertingMonitorConfig]?
        public var autoResolveAfterInactiveMinutes: Int64?
        public var environments: [String]?
        public var notifiers: [ElevenLabs.AlertingSettings.Notifiers]?

        public init(
            monitorConfigs: [String: ElevenLabs.AlertingMonitorConfig]? = nil,
            autoResolveAfterInactiveMinutes: Int64? = nil,
            environments: [String]? = nil,
            notifiers: [ElevenLabs.AlertingSettings.Notifiers]? = nil
        ) {
            self.monitorConfigs = monitorConfigs
            self.autoResolveAfterInactiveMinutes = autoResolveAfterInactiveMinutes
            self.environments = environments
            self.notifiers = notifiers
        }
    }
}

extension ElevenLabs.AlertingSettings.Notifiers {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("webhook") { return .alertingWebhookNotifier(try ElevenLabs.AlertingWebhookNotifier.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") { return .alertingIntegrationNotifier(try ElevenLabs.AlertingIntegrationNotifier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .alertingWebhookNotifier(let value): try ElevenLabs.AlertingWebhookNotifier.coder.json(value)
                case .alertingIntegrationNotifier(let value): try ElevenLabs.AlertingIntegrationNotifier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AlertingSettings {
    public enum Notifiers: Hashable, Sendable, JSON.Coded {
        indirect case alertingWebhookNotifier(ElevenLabs.AlertingWebhookNotifier)
        indirect case alertingIntegrationNotifier(ElevenLabs.AlertingIntegrationNotifier)
        case other(JSON)
    }
}
