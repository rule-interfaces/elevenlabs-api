public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentResponseAttachment: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var name: String
        public var mimeType: String?

        public init(url: String, name: String, mimeType: String? = nil) {
            self.url = url
            self.name = name
            self.mimeType = mimeType
        }
    }
}
