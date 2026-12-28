public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowlistItem: Hashable, Sendable, JSON.Coded {
        public var hostname: String

        public init(hostname: String) {
            self.hostname = hostname
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedValues: Hashable, Sendable, JSON.Coded {
        public var dynamicVariable: String
        public var skipIfMissing: Bool?

        public init(dynamicVariable: String, skipIfMissing: Bool? = nil) {
            self.dynamicVariable = dynamicVariable
            self.skipIfMissing = skipIfMissing
        }
    }
}
