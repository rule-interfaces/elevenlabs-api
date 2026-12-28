public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CanvasPlacement: Hashable, Sendable, JSON.Coded {
        public var xRelative: Double?
        public var yRelative: Double?
        public var scaleX: Double?
        public var scaleY: Double?
        public var pivotX: Double?
        public var pivotY: Double?
        public var skewX: Double?
        public var skewY: Double?
        public var cropTop: Double?
        public var cropRight: Double?
        public var cropBottom: Double?
        public var cropLeft: Double?
        public var flipX: Bool?
        public var flipY: Bool?

        public init(
            xRelative: Double? = nil,
            yRelative: Double? = nil,
            scaleX: Double? = nil,
            scaleY: Double? = nil,
            pivotX: Double? = nil,
            pivotY: Double? = nil,
            skewX: Double? = nil,
            skewY: Double? = nil,
            cropTop: Double? = nil,
            cropRight: Double? = nil,
            cropBottom: Double? = nil,
            cropLeft: Double? = nil,
            flipX: Bool? = nil,
            flipY: Bool? = nil
        ) {
            self.xRelative = xRelative
            self.yRelative = yRelative
            self.scaleX = scaleX
            self.scaleY = scaleY
            self.pivotX = pivotX
            self.pivotY = pivotY
            self.skewX = skewX
            self.skewY = skewY
            self.cropTop = cropTop
            self.cropRight = cropRight
            self.cropBottom = cropBottom
            self.cropLeft = cropLeft
            self.flipX = flipX
            self.flipY = flipY
        }
    }
}
