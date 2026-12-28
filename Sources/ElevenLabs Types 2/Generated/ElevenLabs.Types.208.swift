public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UUITransferConfig: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var protocolDiscriminator: String?
        public var protocolDiscriminatorMode: ElevenLabs.UUITransferConfig.ProtocolDiscriminatorMode?

        public init(data: String, protocolDiscriminator: String? = nil, protocolDiscriminatorMode: ElevenLabs.UUITransferConfig.ProtocolDiscriminatorMode? = nil) {
            self.data = data
            self.protocolDiscriminator = protocolDiscriminator
            self.protocolDiscriminatorMode = protocolDiscriminatorMode
        }
    }
}

extension ElevenLabs.UUITransferConfig.ProtocolDiscriminatorMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prefix": .prefix
            case "pd_parameter": .pdParameter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prefix: "prefix"
        case .pdParameter: "pd_parameter"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.UUITransferConfig {
    public enum ProtocolDiscriminatorMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefix
        case pdParameter
        case other(String)
    }
}
