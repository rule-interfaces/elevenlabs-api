public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteUserVoiceCollectionResponseModel: Hashable, Sendable, JSON.Coded {
        public var collectionId: String

        public init(collectionId: String) {
            self.collectionId = collectionId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditVoiceSettingsResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddVoiceResponseModel: Hashable, Sendable, JSON.Coded {
        public var voiceId: String

        public init(voiceId: String) {
            self.voiceId = voiceId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteVoiceSampleResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}
