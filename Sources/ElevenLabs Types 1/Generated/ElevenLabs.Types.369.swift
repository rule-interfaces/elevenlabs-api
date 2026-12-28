import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerKnowledgeGapParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.AnswerKnowledgeGapParams.SmbToolType.answerKnowledgeGap)
        public let smbToolType: ElevenLabs.AnswerKnowledgeGapParams.SmbToolType

        public init() {
            self.smbToolType = .answerKnowledgeGap
        }

        private init(smbToolType: ElevenLabs.AnswerKnowledgeGapParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.AnswerKnowledgeGapParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.AnswerKnowledgeGapParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case answerKnowledgeGap = "answer_knowledge_gap"
    }
}
