public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceSegment: Hashable, Sendable, JSON.Coded {
        public var voiceId: String
        public var startTimeSeconds: Double
        public var endTimeSeconds: Double
        public var characterStartIndex: Int64
        public var characterEndIndex: Int64
        public var dialogueInputIndex: Int64

        public init(voiceId: String, startTimeSeconds: Double, endTimeSeconds: Double, characterStartIndex: Int64, characterEndIndex: Int64, dialogueInputIndex: Int64) {
            self.voiceId = voiceId
            self.startTimeSeconds = startTimeSeconds
            self.endTimeSeconds = endTimeSeconds
            self.characterStartIndex = characterStartIndex
            self.characterEndIndex = characterEndIndex
            self.dialogueInputIndex = dialogueInputIndex
        }
    }
}
