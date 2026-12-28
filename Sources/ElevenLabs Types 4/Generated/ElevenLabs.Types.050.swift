public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioMachineDetectionConfig: Hashable, Sendable, JSON.Coded {
        public var mode: ElevenLabs.TwilioMachineDetectionConfig.Mode?
        public var actions: [ElevenLabs.TwilioMachineDetectionRule]?

        public init(mode: ElevenLabs.TwilioMachineDetectionConfig.Mode? = nil, actions: [ElevenLabs.TwilioMachineDetectionRule]? = nil) {
            self.mode = mode
            self.actions = actions
        }
    }
}

extension ElevenLabs.TwilioMachineDetectionConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enable": .enable
            case "detect_message_end": .detectMessageEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enable: "enable"
        case .detectMessageEnd: "detect_message_end"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TwilioMachineDetectionConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enable
        case detectMessageEnd
        case other(String)
    }
}
