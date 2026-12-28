public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelephonyCallConfigOutput: Hashable, Sendable, JSON.Coded {
        public var ringingTimeoutSecs: Int64?
        public var twilioCallRecordingEnabled: Bool?
        public var twilioMachineDetection: ElevenLabs.TwilioMachineDetectionConfig?

        public init(ringingTimeoutSecs: Int64? = nil, twilioCallRecordingEnabled: Bool? = nil, twilioMachineDetection: ElevenLabs.TwilioMachineDetectionConfig? = nil) {
            self.ringingTimeoutSecs = ringingTimeoutSecs
            self.twilioCallRecordingEnabled = twilioCallRecordingEnabled
            self.twilioMachineDetection = twilioMachineDetection
        }
    }
}
