import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneVoiceConfigOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PhoneVoiceConfigOutput.Mode.voice)
        public let mode: ElevenLabs.PhoneVoiceConfigOutput.Mode
        public var ringingTimeoutSecs: Int64?
        public var twilioCallRecordingEnabled: Bool?
        public var twilioMachineDetection: ElevenLabs.TwilioMachineDetectionConfig?

        public init(ringingTimeoutSecs: Int64? = nil, twilioCallRecordingEnabled: Bool? = nil, twilioMachineDetection: ElevenLabs.TwilioMachineDetectionConfig? = nil) {
            self.ringingTimeoutSecs = ringingTimeoutSecs
            self.twilioCallRecordingEnabled = twilioCallRecordingEnabled
            self.twilioMachineDetection = twilioMachineDetection
            self.mode = .voice
        }

        private init(mode: ElevenLabs.PhoneVoiceConfigOutput.Mode, ringingTimeoutSecs: Int64?, twilioCallRecordingEnabled: Bool?, twilioMachineDetection: ElevenLabs.TwilioMachineDetectionConfig?) {
            self.mode = mode
            self.ringingTimeoutSecs = ringingTimeoutSecs
            self.twilioCallRecordingEnabled = twilioCallRecordingEnabled
            self.twilioMachineDetection = twilioMachineDetection
        }
    }
}

extension ElevenLabs.PhoneVoiceConfigOutput.Mode {
    public var description: String { rawValue }
}

extension ElevenLabs.PhoneVoiceConfigOutput {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voice
    }
}
