import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExotelTransferInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ExotelTransferInput.TypeValue.exotel)
        public let type: ElevenLabs.ExotelTransferInput.TypeValue
        public var config: ElevenLabs.ExotelTransferInput.Config

        public init(config: ElevenLabs.ExotelTransferInput.Config) {
            self.config = config
            self.type = .exotel
        }

        private init(type: ElevenLabs.ExotelTransferInput.TypeValue, config: ElevenLabs.ExotelTransferInput.Config) {
            self.type = type
            self.config = config
        }
    }
}

extension ElevenLabs.ExotelTransferInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ExotelTransferInput.Config {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("exotel_cold_blind_transfer") {
                    return .exotelColdBlindTransferConfigInput(try ElevenLabs.ExotelColdBlindTransferConfigInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("exotel_warm_transfer") { return .exotelWarmTransferConfigInput(try ElevenLabs.ExotelWarmTransferConfigInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .exotelColdBlindTransferConfigInput(let value): try ElevenLabs.ExotelColdBlindTransferConfigInput.coder.json(value)
                case .exotelWarmTransferConfigInput(let value): try ElevenLabs.ExotelWarmTransferConfigInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ExotelTransferInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exotel
    }
}

extension ElevenLabs.ExotelTransferInput {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case exotelColdBlindTransferConfigInput(ElevenLabs.ExotelColdBlindTransferConfigInput)
        indirect case exotelWarmTransferConfigInput(ElevenLabs.ExotelWarmTransferConfigInput)
        case other(JSON)
    }
}
