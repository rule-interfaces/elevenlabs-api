import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelGroupSessionForAllParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CancelGroupSessionForAllParams.SmbToolType.cancelGroupSessionForAll)
        public let smbToolType: ElevenLabs.CancelGroupSessionForAllParams.SmbToolType

        public init() {
            self.smbToolType = .cancelGroupSessionForAll
        }

        private init(smbToolType: ElevenLabs.CancelGroupSessionForAllParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CancelGroupSessionForAllParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CancelGroupSessionForAllParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancelGroupSessionForAll = "cancel_group_session_for_all"
    }
}
