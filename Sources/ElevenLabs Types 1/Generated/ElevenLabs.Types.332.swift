import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAssetParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateAssetParams.SmbToolType.createAsset)
        public let smbToolType: ElevenLabs.CreateAssetParams.SmbToolType
        public var perResourceTimezones: Bool?

        public init(perResourceTimezones: Bool? = nil) {
            self.perResourceTimezones = perResourceTimezones
            self.smbToolType = .createAsset
        }

        private init(smbToolType: ElevenLabs.CreateAssetParams.SmbToolType, perResourceTimezones: Bool?) {
            self.smbToolType = smbToolType
            self.perResourceTimezones = perResourceTimezones
        }
    }
}

extension ElevenLabs.CreateAssetParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateAssetParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createAsset = "create_asset"
    }
}
