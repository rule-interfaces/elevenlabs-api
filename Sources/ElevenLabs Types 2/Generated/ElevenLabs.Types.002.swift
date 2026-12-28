public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveVoiceFromUserVoiceCollectionResponseModel: Hashable, Sendable, JSON.Coded {
        public var collectionId: String
        public var voiceId: String

        public init(collectionId: String, voiceId: String) {
            self.collectionId = collectionId
            self.voiceId = voiceId
        }
    }
}
