public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchHighlightSegment: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var isHit: Bool

        public init(value: String, isHit: Bool) {
            self.value = value
            self.isHit = isHit
        }
    }
}
