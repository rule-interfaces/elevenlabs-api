public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForcedAlignmentCharacterResponseModel: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var start: Double
        public var end: Double

        public init(text: String, start: Double, end: Double) {
            self.text = text
            self.start = start
            self.end = end
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForcedAlignmentWordResponseModel: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var start: Double
        public var end: Double
        public var loss: Double

        public init(text: String, start: Double, end: Double, loss: Double) {
            self.text = text
            self.start = start
            self.end = end
            self.loss = loss
        }
    }
}
