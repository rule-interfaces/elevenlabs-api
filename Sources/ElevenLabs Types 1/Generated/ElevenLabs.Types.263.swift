public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EffectsSpecOutput: Hashable, Sendable, JSON.Coded {
        public var distance: Double
        public var sendLevel: Double
        public var pan: Double
        public var filterPresetId: String?
        public var environmentId: String?
        public var backgroundNoiseId: String?

        public init(distance: Double, sendLevel: Double, pan: Double, filterPresetId: String? = nil, environmentId: String? = nil, backgroundNoiseId: String? = nil) {
            self.distance = distance
            self.sendLevel = sendLevel
            self.pan = pan
            self.filterPresetId = filterPresetId
            self.environmentId = environmentId
            self.backgroundNoiseId = backgroundNoiseId
        }
    }
}
