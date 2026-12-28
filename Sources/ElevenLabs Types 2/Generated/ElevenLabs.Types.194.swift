public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioMachineDetectionRule: Hashable, Sendable, JSON.Coded {
        public let action: ElevenLabs.TwilioMachineDetectionRule.Action
        public var answeredBy: [ElevenLabs.TwilioMachineDetectionRule.AnsweredBy]

        public init(answeredBy: [ElevenLabs.TwilioMachineDetectionRule.AnsweredBy]) {
            self.answeredBy = answeredBy
            self.action = .hangUp
        }

        private init(action: ElevenLabs.TwilioMachineDetectionRule.Action, answeredBy: [ElevenLabs.TwilioMachineDetectionRule.AnsweredBy]) {
            self.action = action
            self.answeredBy = answeredBy
        }
    }
}

extension ElevenLabs.TwilioMachineDetectionRule.Action {
    public var description: String { rawValue }
}

extension ElevenLabs.TwilioMachineDetectionRule.AnsweredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "human": .human
            case "fax": .fax
            case "unknown": .unknown
            case "machine_start": .machineStart
            case "machine_end_beep": .machineEndBeep
            case "machine_end_silence": .machineEndSilence
            case "machine_end_other": .machineEndOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .human: "human"
        case .fax: "fax"
        case .unknown: "unknown"
        case .machineStart: "machine_start"
        case .machineEndBeep: "machine_end_beep"
        case .machineEndSilence: "machine_end_silence"
        case .machineEndOther: "machine_end_other"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TwilioMachineDetectionRule {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hangUp = "hang_up"
    }
}

extension ElevenLabs.TwilioMachineDetectionRule {
    public enum AnsweredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case human
        case fax
        case unknown
        case machineStart
        case machineEndBeep
        case machineEndSilence
        case machineEndOther
        case other(String)
    }
}
