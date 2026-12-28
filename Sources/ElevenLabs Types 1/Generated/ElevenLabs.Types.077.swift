public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioEffectsBackgroundNoiseResponseModel: Hashable, Sendable, JSON.Coded {
        public var backgroundNoiseId: String
        public var name: String
        public var description: String?

        public init(backgroundNoiseId: String, name: String, description: String? = nil) {
            self.backgroundNoiseId = backgroundNoiseId
            self.name = name
            self.description = description
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryVoiceMatchResponseModel: Hashable, Sendable, JSON.Coded {
        public var libraryVoiceId: String
        public var publicOwnerId: String

        public init(libraryVoiceId: String, publicOwnerId: String) {
            self.libraryVoiceId = libraryVoiceId
            self.publicOwnerId = publicOwnerId
        }
    }
}
