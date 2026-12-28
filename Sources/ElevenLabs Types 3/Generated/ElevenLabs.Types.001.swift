public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAudioIsolationHistoryResponseModel: Hashable, Sendable, JSON.Coded {
        public var items: [ElevenLabs.AudioIsolationHistoryItemResponseModel]
        public var hasMore: Bool

        public init(items: [ElevenLabs.AudioIsolationHistoryItemResponseModel], hasMore: Bool) {
            self.items = items
            self.hasMore = hasMore
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserVoiceCollectionsResponseModel: Hashable, Sendable, JSON.Coded {
        public var collections: [ElevenLabs.UserVoiceCollectionResponseModel]

        public init(collections: [ElevenLabs.UserVoiceCollectionResponseModel]) {
            self.collections = collections
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetVoiceAccentsResponseModel: Hashable, Sendable, JSON.Coded {
        public var accents: [ElevenLabs.VoiceAccentResponseModel]

        public init(accents: [ElevenLabs.VoiceAccentResponseModel]) {
            self.accents = accents
        }
    }
}
