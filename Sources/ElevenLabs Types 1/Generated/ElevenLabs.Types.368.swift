import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListKnowledgeGapsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListKnowledgeGapsParams.SmbToolType.listKnowledgeGaps)
        public let smbToolType: ElevenLabs.ListKnowledgeGapsParams.SmbToolType

        public init() {
            self.smbToolType = .listKnowledgeGaps
        }

        private init(smbToolType: ElevenLabs.ListKnowledgeGapsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListKnowledgeGapsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListKnowledgeGapsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listKnowledgeGaps = "list_knowledge_gaps"
    }
}
