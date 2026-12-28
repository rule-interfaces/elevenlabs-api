import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAssetsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListAssetsParams.SmbToolType.listAssets)
        public let smbToolType: ElevenLabs.ListAssetsParams.SmbToolType
        public var listKwargs: JSON?

        public init(listKwargs: JSON? = nil) {
            self.listKwargs = listKwargs
            self.smbToolType = .listAssets
        }

        private init(smbToolType: ElevenLabs.ListAssetsParams.SmbToolType, listKwargs: JSON?) {
            self.smbToolType = smbToolType
            self.listKwargs = listKwargs
        }
    }
}

extension ElevenLabs.ListAssetsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListAssetsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listAssets = "list_assets"
    }
}
