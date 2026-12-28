public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTargetSegmentUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var translation: String?

        public init(translation: String? = nil) {
            self.translation = translation
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingRegenerateResponse: Hashable, Sendable, JSON.Coded {
        public var regeneratedSegmentIds: [String]
        public var regeneratedSeconds: Double
        public var chargedSeconds: Double
        public var freeRegenerationSecondsRemaining: Double

        public init(regeneratedSegmentIds: [String], regeneratedSeconds: Double, chargedSeconds: Double, freeRegenerationSecondsRemaining: Double) {
            self.regeneratedSegmentIds = regeneratedSegmentIds
            self.regeneratedSeconds = regeneratedSeconds
            self.chargedSeconds = chargedSeconds
            self.freeRegenerationSecondsRemaining = freeRegenerationSecondsRemaining
        }
    }
}
