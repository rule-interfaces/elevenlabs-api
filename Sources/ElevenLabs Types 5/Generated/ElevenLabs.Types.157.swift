public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRuleInput: Hashable, Sendable, JSON.Coded {
        public var providerConfigs: [ElevenLabs.TransferRuleInput.ProviderConfigs]
        public var condition: String

        public init(providerConfigs: [ElevenLabs.TransferRuleInput.ProviderConfigs], condition: String) {
            self.providerConfigs = providerConfigs
            self.condition = condition
        }
    }
}

extension ElevenLabs.TransferRuleInput.ProviderConfigs {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("twilio") { return .twilioTransferInput(try ElevenLabs.TwilioTransferInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sip_trunk") { return .sipTransferInput(try ElevenLabs.SIPTransferInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("exotel") { return .exotelTransferInput(try ElevenLabs.ExotelTransferInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .twilioTransferInput(let value): try ElevenLabs.TwilioTransferInput.coder.json(value)
                case .sipTransferInput(let value): try ElevenLabs.SIPTransferInput.coder.json(value)
                case .exotelTransferInput(let value): try ElevenLabs.ExotelTransferInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TransferRuleInput {
    public enum ProviderConfigs: Hashable, Sendable, JSON.Coded {
        indirect case twilioTransferInput(ElevenLabs.TwilioTransferInput)
        indirect case sipTransferInput(ElevenLabs.SIPTransferInput)
        indirect case exotelTransferInput(ElevenLabs.ExotelTransferInput)
        case other(JSON)
    }
}
