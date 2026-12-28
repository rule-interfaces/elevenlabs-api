import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExotelColdBlindTransferConfigInput: Hashable, Sendable, JSON.Coded {
        public var transferDestination: ElevenLabs.ExotelColdBlindTransferConfigInput.TransferDestination
        @Absent(ElevenLabs.ExotelColdBlindTransferConfigInput.TypeValue.exotelColdBlindTransfer)
        public let type: ElevenLabs.ExotelColdBlindTransferConfigInput.TypeValue

        public init(transferDestination: ElevenLabs.ExotelColdBlindTransferConfigInput.TransferDestination) {
            self.transferDestination = transferDestination
            self.type = .exotelColdBlindTransfer
        }

        private init(transferDestination: ElevenLabs.ExotelColdBlindTransferConfigInput.TransferDestination, type: ElevenLabs.ExotelColdBlindTransferConfigInput.TypeValue) {
            self.transferDestination = transferDestination
            self.type = type
        }
    }
}

extension ElevenLabs.ExotelColdBlindTransferConfigInput.TransferDestination {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone") { return .phoneDestinationInput(try ElevenLabs.PhoneDestinationInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("phone_dynamic_variable") {
                    return .phoneDynamicVariableDestinationInput(try ElevenLabs.PhoneDynamicVariableDestinationInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .phoneDestinationInput(let value): try ElevenLabs.PhoneDestinationInput.coder.json(value)
                case .phoneDynamicVariableDestinationInput(let value): try ElevenLabs.PhoneDynamicVariableDestinationInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ExotelColdBlindTransferConfigInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ExotelColdBlindTransferConfigInput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneDestinationInput(ElevenLabs.PhoneDestinationInput)
        indirect case phoneDynamicVariableDestinationInput(ElevenLabs.PhoneDynamicVariableDestinationInput)
        case other(JSON)
    }
}

extension ElevenLabs.ExotelColdBlindTransferConfigInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exotelColdBlindTransfer = "exotel_cold_blind_transfer"
    }
}
