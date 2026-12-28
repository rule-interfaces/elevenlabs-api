public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPServerMetadataResponseModel: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var ownerUserId: String?

        public init(createdAt: Int64, ownerUserId: String? = nil) {
            self.createdAt = createdAt
            self.ownerUserId = ownerUserId
        }
    }
}
