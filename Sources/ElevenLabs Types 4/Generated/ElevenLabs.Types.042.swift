public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON

extension ElevenLabs {
    public enum WebhookTarget: Hashable, Sendable, JSON.Coded {
        indirect case webhookTargetAll(ElevenLabs.WebhookTargetAll)
        indirect case webhookTargetIds(ElevenLabs.WebhookTargetIds)
        case other(JSON)
    }
}

extension ElevenLabs.WebhookTarget {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ids") { return .webhookTargetIds(try ElevenLabs.WebhookTargetIds.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("all") { return .webhookTargetAll(try ElevenLabs.WebhookTargetAll.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .webhookTargetAll(let value): try ElevenLabs.WebhookTargetAll.coder.json(value)
                case .webhookTargetIds(let value): try ElevenLabs.WebhookTargetIds.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
