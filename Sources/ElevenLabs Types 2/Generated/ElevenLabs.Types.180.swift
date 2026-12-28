public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StudioTextStyleOutlineModel: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var color: String
        public var opacity: Double
        public var width: Double

        public init(enabled: Bool, color: String, opacity: Double, width: Double) {
            self.enabled = enabled
            self.color = color
            self.opacity = opacity
            self.width = width
        }
    }
}
