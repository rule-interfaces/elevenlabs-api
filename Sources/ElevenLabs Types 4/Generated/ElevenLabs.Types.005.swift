public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatermarkCheck: Hashable, Sendable, JSON.Coded {
        public var isDetected: Bool
        public var details: ElevenLabs.WatermarkDetails?

        public init(isDetected: Bool, details: ElevenLabs.WatermarkDetails? = nil) {
            self.isDetected = isDetected
            self.details = details
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLibraryVoicesResponseModel: Hashable, Sendable, JSON.Coded {
        public var voices: [ElevenLabs.LibraryVoiceResponseModel]
        public var hasMore: Bool
        public var totalCount: Int64?
        public var lastSortId: String?

        public init(voices: [ElevenLabs.LibraryVoiceResponseModel], hasMore: Bool, totalCount: Int64? = nil, lastSortId: String? = nil) {
            self.voices = voices
            self.hasMore = hasMore
            self.totalCount = totalCount
            self.lastSortId = lastSortId
        }
    }
}
