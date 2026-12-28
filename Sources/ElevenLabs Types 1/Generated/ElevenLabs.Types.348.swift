import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelGroupSessionRegistrationParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CancelGroupSessionRegistrationParams.SmbToolType.cancelGroupSessionRegistration)
        public let smbToolType: ElevenLabs.CancelGroupSessionRegistrationParams.SmbToolType

        public init() {
            self.smbToolType = .cancelGroupSessionRegistration
        }

        private init(smbToolType: ElevenLabs.CancelGroupSessionRegistrationParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CancelGroupSessionRegistrationParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CancelGroupSessionRegistrationParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancelGroupSessionRegistration = "cancel_group_session_registration"
    }
}
