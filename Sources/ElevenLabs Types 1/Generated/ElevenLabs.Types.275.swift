public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTranscriptCharacter: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var startS: Double?
        public var endS: Double?

        public init(text: String? = nil, startS: Double? = nil, endS: Double? = nil) {
            self.text = text
            self.startS = startS
            self.endS = endS
        }
    }
}
