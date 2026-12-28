import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScheduleParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetScheduleParams.SmbToolType.getSchedule)
        public let smbToolType: ElevenLabs.GetScheduleParams.SmbToolType
        public var includeLocationFilter: Bool?

        public init(includeLocationFilter: Bool? = nil) {
            self.includeLocationFilter = includeLocationFilter
            self.smbToolType = .getSchedule
        }

        private init(smbToolType: ElevenLabs.GetScheduleParams.SmbToolType, includeLocationFilter: Bool?) {
            self.smbToolType = smbToolType
            self.includeLocationFilter = includeLocationFilter
        }
    }
}

extension ElevenLabs.GetScheduleParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetScheduleParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getSchedule = "get_schedule"
    }
}
