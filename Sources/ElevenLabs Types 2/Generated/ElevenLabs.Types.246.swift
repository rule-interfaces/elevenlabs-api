public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticAssetReference: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.StaticAssetReference.TypeValue
        public var assetId: String

        public init(assetId: String) {
            self.assetId = assetId
            self.type = .asset
        }

        private init(type: ElevenLabs.StaticAssetReference.TypeValue, assetId: String) {
            self.type = type
            self.assetId = assetId
        }
    }
}

extension ElevenLabs.StaticAssetReference.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.StaticAssetReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asset
    }
}
