import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetClientAppointmentsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetClientAppointmentsParams.SmbToolType.getClientAppointments)
        public let smbToolType: ElevenLabs.GetClientAppointmentsParams.SmbToolType
        public var includeCancelled: Bool?

        public init(includeCancelled: Bool? = nil) {
            self.includeCancelled = includeCancelled
            self.smbToolType = .getClientAppointments
        }

        private init(smbToolType: ElevenLabs.GetClientAppointmentsParams.SmbToolType, includeCancelled: Bool?) {
            self.smbToolType = smbToolType
            self.includeCancelled = includeCancelled
        }
    }
}

extension ElevenLabs.GetClientAppointmentsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetClientAppointmentsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getClientAppointments = "get_client_appointments"
    }
}
