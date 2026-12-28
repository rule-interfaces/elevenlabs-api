import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteStaffParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteStaffParams.SmbToolType.deleteStaff)
        public let smbToolType: ElevenLabs.DeleteStaffParams.SmbToolType

        public init() {
            self.smbToolType = .deleteStaff
        }

        private init(smbToolType: ElevenLabs.DeleteStaffParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteStaffParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteStaffParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteStaff = "delete_staff"
    }
}
