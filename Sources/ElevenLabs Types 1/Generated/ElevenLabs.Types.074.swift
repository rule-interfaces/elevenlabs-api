public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DialogueInputResponseModel: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var voiceId: String
        public var voiceName: String

        public init(text: String, voiceId: String, voiceName: String) {
            self.text = text
            self.voiceId = voiceId
            self.voiceName = voiceName
        }
    }
}
