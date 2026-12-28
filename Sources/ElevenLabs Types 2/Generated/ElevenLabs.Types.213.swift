public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertingSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var monitorConfigs: [String: ElevenLabs.AlertingMonitorConfig]?
        public var autoResolveAfterInactiveMinutes: Int64?
        public var environments: [String]?
        public var notifiers: [ElevenLabs.AlertingSettingsResponse.Notifiers]?

        public init(
            monitorConfigs: [String: ElevenLabs.AlertingMonitorConfig]? = nil,
            autoResolveAfterInactiveMinutes: Int64? = nil,
            environments: [String]? = nil,
            notifiers: [ElevenLabs.AlertingSettingsResponse.Notifiers]? = nil
        ) {
            self.monitorConfigs = monitorConfigs
            self.autoResolveAfterInactiveMinutes = autoResolveAfterInactiveMinutes
            self.environments = environments
            self.notifiers = notifiers
        }
    }
}

extension ElevenLabs.AlertingSettingsResponse.Notifiers {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("webhook") { return .alertingWebhookNotifierResponse(try ElevenLabs.AlertingWebhookNotifierResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") { return .alertingIntegrationNotifierResponse(try ElevenLabs.AlertingIntegrationNotifierResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .alertingWebhookNotifierResponse(let value): try ElevenLabs.AlertingWebhookNotifierResponse.coder.json(value)
                case .alertingIntegrationNotifierResponse(let value): try ElevenLabs.AlertingIntegrationNotifierResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AlertingSettingsResponse {
    public enum Notifiers: Hashable, Sendable, JSON.Coded {
        indirect case alertingWebhookNotifierResponse(ElevenLabs.AlertingWebhookNotifierResponse)
        indirect case alertingIntegrationNotifierResponse(ElevenLabs.AlertingIntegrationNotifierResponse)
        case other(JSON)
    }
}
