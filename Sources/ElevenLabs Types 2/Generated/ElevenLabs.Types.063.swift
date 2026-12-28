public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetListResponse: Hashable, Sendable, JSON.Coded {
        public var assets: [ElevenLabs.AssetResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(assets: [ElevenLabs.AssetResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.assets = assets
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
