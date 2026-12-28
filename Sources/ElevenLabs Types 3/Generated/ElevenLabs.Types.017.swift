public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPronunciationDictionariesMetadataResponseModel: Hashable, Sendable, JSON.Coded {
        public var pronunciationDictionaries: [ElevenLabs.GetPronunciationDictionaryMetadataResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(pronunciationDictionaries: [ElevenLabs.GetPronunciationDictionaryMetadataResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.pronunciationDictionaries = pronunciationDictionaries
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
