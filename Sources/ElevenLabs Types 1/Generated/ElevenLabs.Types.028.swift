public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetectedEntity: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var entityType: String
        public var startChar: Int64
        public var endChar: Int64

        public init(text: String, entityType: String, startChar: Int64, endChar: Int64) {
            self.text = text
            self.entityType = entityType
            self.startChar = startChar
            self.endChar = endChar
        }
    }
}
