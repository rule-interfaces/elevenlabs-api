public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptAgentAPIModelOverrideConfig: Hashable, Sendable, JSON.Coded {
        public var prompt: Bool?
        public var llm: Bool?
        public var reasoningEffort: Bool?
        public var toolIds: Bool?
        public var toolIdsStrict: Bool?
        public var nativeMcpServerIds: Bool?
        public var knowledgeBase: Bool?

        public init(
            prompt: Bool? = nil,
            llm: Bool? = nil,
            reasoningEffort: Bool? = nil,
            toolIds: Bool? = nil,
            toolIdsStrict: Bool? = nil,
            nativeMcpServerIds: Bool? = nil,
            knowledgeBase: Bool? = nil
        ) {
            self.prompt = prompt
            self.llm = llm
            self.reasoningEffort = reasoningEffort
            self.toolIds = toolIds
            self.toolIdsStrict = toolIdsStrict
            self.nativeMcpServerIds = nativeMcpServerIds
            self.knowledgeBase = knowledgeBase
        }
    }
}
