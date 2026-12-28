import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStaffParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateStaffParams.SmbToolType.updateStaff)
        public let smbToolType: ElevenLabs.UpdateStaffParams.SmbToolType
        public var perResourceTimezones: Bool?

        public init(perResourceTimezones: Bool? = nil) {
            self.perResourceTimezones = perResourceTimezones
            self.smbToolType = .updateStaff
        }

        private init(smbToolType: ElevenLabs.UpdateStaffParams.SmbToolType, perResourceTimezones: Bool?) {
            self.smbToolType = smbToolType
            self.perResourceTimezones = perResourceTimezones
        }
    }
}

extension ElevenLabs.UpdateStaffParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStaffParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateStaff = "update_staff"
    }
}
