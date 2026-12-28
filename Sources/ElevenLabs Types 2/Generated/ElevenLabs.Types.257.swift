public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredUsagePlatformLimit: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var usage: Int64?

        public init(limit: Int64? = nil, usage: Int64? = nil) {
            self.limit = limit
            self.usage = usage
        }
    }
}
