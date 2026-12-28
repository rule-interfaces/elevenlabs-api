public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetResponse: Hashable, Sendable, JSON.Coded {
        public var assetId: String
        public var name: String
        public var mimeType: String
        public var createdAtUnix: Int64
        public var contentUrl: String?

        public init(assetId: String, name: String, mimeType: String, createdAtUnix: Int64, contentUrl: String? = nil) {
            self.assetId = assetId
            self.name = name
            self.mimeType = mimeType
            self.createdAtUnix = createdAtUnix
            self.contentUrl = contentUrl
        }
    }
}
