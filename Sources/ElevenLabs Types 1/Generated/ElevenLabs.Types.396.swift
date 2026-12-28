import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerGetClientAppointmentsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OwnerGetClientAppointmentsParams.SmbToolType.ownerGetClientAppointments)
        public let smbToolType: ElevenLabs.OwnerGetClientAppointmentsParams.SmbToolType
        public var includeCancelled: Bool?

        public init(includeCancelled: Bool? = nil) {
            self.includeCancelled = includeCancelled
            self.smbToolType = .ownerGetClientAppointments
        }

        private init(smbToolType: ElevenLabs.OwnerGetClientAppointmentsParams.SmbToolType, includeCancelled: Bool?) {
            self.smbToolType = smbToolType
            self.includeCancelled = includeCancelled
        }
    }
}

extension ElevenLabs.OwnerGetClientAppointmentsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.OwnerGetClientAppointmentsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownerGetClientAppointments = "owner_get_client_appointments"
    }
}
