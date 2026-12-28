import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerListStaffParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OwnerListStaffParams.SmbToolType.ownerListStaff)
        public let smbToolType: ElevenLabs.OwnerListStaffParams.SmbToolType
        public var listKwargs: JSON?

        public init(listKwargs: JSON? = nil) {
            self.listKwargs = listKwargs
            self.smbToolType = .ownerListStaff
        }

        private init(smbToolType: ElevenLabs.OwnerListStaffParams.SmbToolType, listKwargs: JSON?) {
            self.smbToolType = smbToolType
            self.listKwargs = listKwargs
        }
    }
}

extension ElevenLabs.OwnerListStaffParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.OwnerListStaffParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownerListStaff = "owner_list_staff"
    }
}
