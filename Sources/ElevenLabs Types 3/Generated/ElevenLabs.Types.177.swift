public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExotelColdBlindTransferConfigOutput: Hashable, Sendable, JSON.Coded {
        public var transferDestination: ElevenLabs.ExotelColdBlindTransferConfigOutput.TransferDestination
        public let type: ElevenLabs.ExotelColdBlindTransferConfigOutput.TypeValue

        public init(transferDestination: ElevenLabs.ExotelColdBlindTransferConfigOutput.TransferDestination) {
            self.transferDestination = transferDestination
            self.type = .exotelColdBlindTransfer
        }

        private init(transferDestination: ElevenLabs.ExotelColdBlindTransferConfigOutput.TransferDestination, type: ElevenLabs.ExotelColdBlindTransferConfigOutput.TypeValue) {
            self.transferDestination = transferDestination
            self.type = type
        }
    }
}

extension ElevenLabs.ExotelColdBlindTransferConfigOutput.TransferDestination {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone") { return .phoneDestinationOutput(try ElevenLabs.PhoneDestinationOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("phone_dynamic_variable") {
                    return .phoneDynamicVariableDestinationOutput(try ElevenLabs.PhoneDynamicVariableDestinationOutput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .phoneDestinationOutput(let value): try ElevenLabs.PhoneDestinationOutput.coder.json(value)
                case .phoneDynamicVariableDestinationOutput(let value): try ElevenLabs.PhoneDynamicVariableDestinationOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ExotelColdBlindTransferConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ExotelColdBlindTransferConfigOutput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneDestinationOutput(ElevenLabs.PhoneDestinationOutput)
        indirect case phoneDynamicVariableDestinationOutput(ElevenLabs.PhoneDynamicVariableDestinationOutput)
        case other(JSON)
    }
}

extension ElevenLabs.ExotelColdBlindTransferConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exotelColdBlindTransfer = "exotel_cold_blind_transfer"
    }
}
