import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAssetParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteAssetParams.SmbToolType.deleteAsset)
        public let smbToolType: ElevenLabs.DeleteAssetParams.SmbToolType

        public init() {
            self.smbToolType = .deleteAsset
        }

        private init(smbToolType: ElevenLabs.DeleteAssetParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteAssetParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteAssetParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteAsset = "delete_asset"
    }
}
