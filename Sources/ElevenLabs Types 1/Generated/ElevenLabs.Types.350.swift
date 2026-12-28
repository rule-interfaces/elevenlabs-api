import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteGroupSessionParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteGroupSessionParams.SmbToolType.deleteGroupSession)
        public let smbToolType: ElevenLabs.DeleteGroupSessionParams.SmbToolType

        public init() {
            self.smbToolType = .deleteGroupSession
        }

        private init(smbToolType: ElevenLabs.DeleteGroupSessionParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteGroupSessionParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteGroupSessionParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteGroupSession = "delete_group_session"
    }
}
