import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptOutSmsReminderParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OptOutSmsReminderParams.SmbToolType.optOutSmsReminder)
        public let smbToolType: ElevenLabs.OptOutSmsReminderParams.SmbToolType

        public init() {
            self.smbToolType = .optOutSmsReminder
        }

        private init(smbToolType: ElevenLabs.OptOutSmsReminderParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.OptOutSmsReminderParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.OptOutSmsReminderParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optOutSmsReminder = "opt_out_sms_reminder"
    }
}
