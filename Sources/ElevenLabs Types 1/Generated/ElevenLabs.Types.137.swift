import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseRagToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.KnowledgeBaseRagToolConfig.SystemToolType.knowledgeBaseRag)
        public let systemToolType: ElevenLabs.KnowledgeBaseRagToolConfig.SystemToolType

        public init() {
            self.systemToolType = .knowledgeBaseRag
        }

        private init(systemToolType: ElevenLabs.KnowledgeBaseRagToolConfig.SystemToolType) {
            self.systemToolType = systemToolType
        }
    }
}

extension ElevenLabs.KnowledgeBaseRagToolConfig.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.KnowledgeBaseRagToolConfig {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case knowledgeBaseRag = "knowledge_base_rag"
    }
}
