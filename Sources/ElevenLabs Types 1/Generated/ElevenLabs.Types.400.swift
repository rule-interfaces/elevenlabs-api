public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileInputConfigWorkflowOverride: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var maxFilesInMemory: Int64?
        public var maxFilesPerConversation: Int64?

        public init(enabled: Bool? = nil, maxFilesInMemory: Int64? = nil, maxFilesPerConversation: Int64? = nil) {
            self.enabled = enabled
            self.maxFilesInMemory = maxFilesInMemory
            self.maxFilesPerConversation = maxFilesPerConversation
        }
    }
}
