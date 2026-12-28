import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAssetParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateAssetParams.SmbToolType.updateAsset)
        public let smbToolType: ElevenLabs.UpdateAssetParams.SmbToolType
        public var perResourceTimezones: Bool?

        public init(perResourceTimezones: Bool? = nil) {
            self.perResourceTimezones = perResourceTimezones
            self.smbToolType = .updateAsset
        }

        private init(smbToolType: ElevenLabs.UpdateAssetParams.SmbToolType, perResourceTimezones: Bool?) {
            self.smbToolType = smbToolType
            self.perResourceTimezones = perResourceTimezones
        }
    }
}

extension ElevenLabs.UpdateAssetParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateAssetParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateAsset = "update_asset"
    }
}
