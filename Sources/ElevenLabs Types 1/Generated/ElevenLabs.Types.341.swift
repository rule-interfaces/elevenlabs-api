import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateClientAppointmentParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateClientAppointmentParams.SmbToolType.createClientAppointment)
        public let smbToolType: ElevenLabs.CreateClientAppointmentParams.SmbToolType

        public init() {
            self.smbToolType = .createClientAppointment
        }

        private init(smbToolType: ElevenLabs.CreateClientAppointmentParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateClientAppointmentParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateClientAppointmentParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createClientAppointment = "create_client_appointment"
    }
}
