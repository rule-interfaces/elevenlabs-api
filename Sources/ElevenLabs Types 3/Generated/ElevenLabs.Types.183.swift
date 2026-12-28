public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RagConfigWorkflowOverrideOutput: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var embeddingModel: ElevenLabs.RagConfigWorkflowOverrideOutput.EmbeddingModel?
        public var maxVectorDistance: Double?
        public var maxDocumentsLength: Int64?
        public var maxRetrievedRagChunksCount: Int64?
        public var numCandidates: Int64?
        public var queryRewritePromptOverride: String?
        public var knowledgeBaseToolInfo: ElevenLabs.KnowledgeBaseToolInfo?
        public var includeSourceUrls: Bool?

        public init(
            enabled: Bool? = nil,
            embeddingModel: ElevenLabs.RagConfigWorkflowOverrideOutput.EmbeddingModel? = nil,
            maxVectorDistance: Double? = nil,
            maxDocumentsLength: Int64? = nil,
            maxRetrievedRagChunksCount: Int64? = nil,
            numCandidates: Int64? = nil,
            queryRewritePromptOverride: String? = nil,
            knowledgeBaseToolInfo: ElevenLabs.KnowledgeBaseToolInfo? = nil,
            includeSourceUrls: Bool? = nil
        ) {
            self.enabled = enabled
            self.embeddingModel = embeddingModel
            self.maxVectorDistance = maxVectorDistance
            self.maxDocumentsLength = maxDocumentsLength
            self.maxRetrievedRagChunksCount = maxRetrievedRagChunksCount
            self.numCandidates = numCandidates
            self.queryRewritePromptOverride = queryRewritePromptOverride
            self.knowledgeBaseToolInfo = knowledgeBaseToolInfo
            self.includeSourceUrls = includeSourceUrls
        }
    }
}

extension ElevenLabs.RagConfigWorkflowOverrideOutput.EmbeddingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "e5_mistral_7b_instruct": .e5Mistral7BInstruct
            case "multilingual_e5_large_instruct": .multilingualE5LargeInstruct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .e5Mistral7BInstruct: "e5_mistral_7b_instruct"
        case .multilingualE5LargeInstruct: "multilingual_e5_large_instruct"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.RagConfigWorkflowOverrideOutput {
    public enum EmbeddingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e5Mistral7BInstruct
        case multilingualE5LargeInstruct
        case other(String)
    }
}
