public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRuleOutput: Hashable, Sendable, JSON.Coded {
        public var providerConfigs: [ElevenLabs.TransferRuleOutput.ProviderConfigs]
        public var condition: String

        public init(providerConfigs: [ElevenLabs.TransferRuleOutput.ProviderConfigs], condition: String) {
            self.providerConfigs = providerConfigs
            self.condition = condition
        }
    }
}

extension ElevenLabs.TransferRuleOutput.ProviderConfigs {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("twilio") { return .twilioTransferOutput(try ElevenLabs.TwilioTransferOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sip_trunk") { return .sipTransferOutput(try ElevenLabs.SIPTransferOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("exotel") { return .exotelTransferOutput(try ElevenLabs.ExotelTransferOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .twilioTransferOutput(let value): try ElevenLabs.TwilioTransferOutput.coder.json(value)
                case .sipTransferOutput(let value): try ElevenLabs.SIPTransferOutput.coder.json(value)
                case .exotelTransferOutput(let value): try ElevenLabs.ExotelTransferOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TransferRuleOutput {
    public enum ProviderConfigs: Hashable, Sendable, JSON.Coded {
        indirect case twilioTransferOutput(ElevenLabs.TwilioTransferOutput)
        indirect case sipTransferOutput(ElevenLabs.SIPTransferOutput)
        indirect case exotelTransferOutput(ElevenLabs.ExotelTransferOutput)
        case other(JSON)
    }
}
