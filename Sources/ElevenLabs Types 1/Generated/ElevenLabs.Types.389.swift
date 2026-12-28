import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptInSmsReminderParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OptInSmsReminderParams.SmbToolType.optInSmsReminder)
        public let smbToolType: ElevenLabs.OptInSmsReminderParams.SmbToolType

        public init() {
            self.smbToolType = .optInSmsReminder
        }

        private init(smbToolType: ElevenLabs.OptInSmsReminderParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.OptInSmsReminderParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.OptInSmsReminderParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optInSmsReminder = "opt_in_sms_reminder"
    }
}
