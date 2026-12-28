import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleGroupSessionParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ScheduleGroupSessionParams.SmbToolType.scheduleGroupSession)
        public let smbToolType: ElevenLabs.ScheduleGroupSessionParams.SmbToolType

        public init() {
            self.smbToolType = .scheduleGroupSession
        }

        private init(smbToolType: ElevenLabs.ScheduleGroupSessionParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ScheduleGroupSessionParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ScheduleGroupSessionParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleGroupSession = "schedule_group_session"
    }
}
