public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMUsageCalculatorResponseModel: Hashable, Sendable, JSON.Coded {
        public var llmPrices: [ElevenLabs.LLMUsageCalculatorLLMResponseModel]

        public init(llmPrices: [ElevenLabs.LLMUsageCalculatorLLMResponseModel]) {
            self.llmPrices = llmPrices
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAgentTestFolderResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var folderPath: [ElevenLabs.AgentTestFolderPathSegmentResponseModel]?
        public var childrenCount: Int64?

        public init(id: String, name: String, folderPath: [ElevenLabs.AgentTestFolderPathSegmentResponseModel]? = nil, childrenCount: Int64? = nil) {
            self.id = id
            self.name = name
            self.folderPath = folderPath
            self.childrenCount = childrenCount
        }
    }
}
