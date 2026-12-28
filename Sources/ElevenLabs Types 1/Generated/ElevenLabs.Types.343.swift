import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAppointmentByConfirmationNumberParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetAppointmentByConfirmationNumberParams.SmbToolType.getAppointmentByConfirmationNumber)
        public let smbToolType: ElevenLabs.GetAppointmentByConfirmationNumberParams.SmbToolType

        public init() {
            self.smbToolType = .getAppointmentByConfirmationNumber
        }

        private init(smbToolType: ElevenLabs.GetAppointmentByConfirmationNumberParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.GetAppointmentByConfirmationNumberParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetAppointmentByConfirmationNumberParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getAppointmentByConfirmationNumber = "get_appointment_by_confirmation_number"
    }
}
