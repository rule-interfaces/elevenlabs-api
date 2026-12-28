public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisItemsResponseModel: Hashable, Sendable, JSON.Coded {
        public var analysisItems: [ElevenLabs.AnalysisItemResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(analysisItems: [ElevenLabs.AnalysisItemResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.analysisItems = analysisItems
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
