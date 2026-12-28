import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListStaffParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListStaffParams.SmbToolType.listStaff)
        public let smbToolType: ElevenLabs.ListStaffParams.SmbToolType
        public var listKwargs: JSON?

        public init(listKwargs: JSON? = nil) {
            self.listKwargs = listKwargs
            self.smbToolType = .listStaff
        }

        private init(smbToolType: ElevenLabs.ListStaffParams.SmbToolType, listKwargs: JSON?) {
            self.smbToolType = smbToolType
            self.listKwargs = listKwargs
        }
    }
}

extension ElevenLabs.ListStaffParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListStaffParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listStaff = "list_staff"
    }
}
