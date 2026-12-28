public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPApprovedToolDefinition: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var inputSchema: JSON?

        public init(description: String? = nil, inputSchema: JSON? = nil) {
            self.description = description
            self.inputSchema = inputSchema
        }
    }
}
