public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetVoicesV2ResponseModel: Hashable, Sendable, JSON.Coded {
        public var voices: [ElevenLabs.VoiceResponseModel]
        public var hasMore: Bool
        public var totalCount: Int64
        public var nextPageToken: String?

        public init(voices: [ElevenLabs.VoiceResponseModel], hasMore: Bool, totalCount: Int64, nextPageToken: String? = nil) {
            self.voices = voices
            self.hasMore = hasMore
            self.totalCount = totalCount
            self.nextPageToken = nextPageToken
        }
    }
}
