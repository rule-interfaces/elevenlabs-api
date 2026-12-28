public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechToTextCharacterResponseModel: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var start: Double?
        public var end: Double?

        public init(text: String, start: Double? = nil, end: Double? = nil) {
            self.text = text
            self.start = start
            self.end = end
        }
    }
}
