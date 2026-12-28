import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateGroupSessionSeatsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateGroupSessionSeatsParams.SmbToolType.updateGroupSessionSeats)
        public let smbToolType: ElevenLabs.UpdateGroupSessionSeatsParams.SmbToolType

        public init() {
            self.smbToolType = .updateGroupSessionSeats
        }

        private init(smbToolType: ElevenLabs.UpdateGroupSessionSeatsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateGroupSessionSeatsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateGroupSessionSeatsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateGroupSessionSeats = "update_group_session_seats"
    }
}
