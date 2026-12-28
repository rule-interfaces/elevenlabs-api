public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAITracingConfiguration: Hashable, Sendable, JSON.Coded {
        public var groupId: String?
        public var workflowName: String?
        public var metadata: JSON?

        public init(groupId: String? = nil, workflowName: String? = nil, metadata: JSON? = nil) {
            self.groupId = groupId
            self.workflowName = workflowName
            self.metadata = metadata
        }
    }
}
