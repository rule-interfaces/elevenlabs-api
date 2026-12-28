import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerListAssetsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OwnerListAssetsParams.SmbToolType.ownerListAssets)
        public let smbToolType: ElevenLabs.OwnerListAssetsParams.SmbToolType
        public var listKwargs: JSON?

        public init(listKwargs: JSON? = nil) {
            self.listKwargs = listKwargs
            self.smbToolType = .ownerListAssets
        }

        private init(smbToolType: ElevenLabs.OwnerListAssetsParams.SmbToolType, listKwargs: JSON?) {
            self.smbToolType = smbToolType
            self.listKwargs = listKwargs
        }
    }
}

extension ElevenLabs.OwnerListAssetsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.OwnerListAssetsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownerListAssets = "owner_list_assets"
    }
}
