public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteHistoryItemResponse: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSampleResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddVoiceToUserVoiceCollectionResponseModel: Hashable, Sendable, JSON.Coded {
        public var collectionId: String
        public var voiceId: String

        public init(collectionId: String, voiceId: String) {
            self.collectionId = collectionId
            self.voiceId = voiceId
        }
    }
}
