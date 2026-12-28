import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckServiceAvailabilityParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CheckServiceAvailabilityParams.SmbToolType.checkServiceAvailability)
        public let smbToolType: ElevenLabs.CheckServiceAvailabilityParams.SmbToolType

        public init() {
            self.smbToolType = .checkServiceAvailability
        }

        private init(smbToolType: ElevenLabs.CheckServiceAvailabilityParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CheckServiceAvailabilityParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CheckServiceAvailabilityParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case checkServiceAvailability = "check_service_availability"
    }
}
