public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoKeyMoment: Hashable, Sendable, JSON.Coded {
        public var timestampMs: Int64
        public var type: String
        public var description: String

        public init(timestampMs: Int64, type: String, description: String) {
            self.timestampMs = timestampMs
            self.type = type
            self.description = description
        }
    }
}
