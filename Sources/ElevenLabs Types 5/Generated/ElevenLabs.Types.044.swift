public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisItemVersionsResponseModel: Hashable, Sendable, JSON.Coded {
        public var versions: [ElevenLabs.AnalysisItemVersionResponseModel]
        public var currentVersionId: String
        public var hasMore: Bool
        public var nextCursor: String?

        public init(versions: [ElevenLabs.AnalysisItemVersionResponseModel], currentVersionId: String, hasMore: Bool, nextCursor: String? = nil) {
            self.versions = versions
            self.currentVersionId = currentVersionId
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
