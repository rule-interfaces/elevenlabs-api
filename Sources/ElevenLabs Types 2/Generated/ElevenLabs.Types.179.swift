public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StudioTextStyleShadowModel: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var color: String
        public var opacity: Double
        public var blur: Double
        public var offsetX: Double
        public var offsetY: Double

        public init(enabled: Bool, color: String, opacity: Double, blur: Double, offsetX: Double, offsetY: Double) {
            self.enabled = enabled
            self.color = color
            self.opacity = opacity
            self.blur = blur
            self.offsetX = offsetX
            self.offsetY = offsetY
        }
    }
}
