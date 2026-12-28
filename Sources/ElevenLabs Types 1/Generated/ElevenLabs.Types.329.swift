import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateStaffParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateStaffParams.SmbToolType.createStaff)
        public let smbToolType: ElevenLabs.CreateStaffParams.SmbToolType
        public var perResourceTimezones: Bool?

        public init(perResourceTimezones: Bool? = nil) {
            self.perResourceTimezones = perResourceTimezones
            self.smbToolType = .createStaff
        }

        private init(smbToolType: ElevenLabs.CreateStaffParams.SmbToolType, perResourceTimezones: Bool?) {
            self.smbToolType = smbToolType
            self.perResourceTimezones = perResourceTimezones
        }
    }
}

extension ElevenLabs.CreateStaffParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateStaffParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createStaff = "create_staff"
    }
}
