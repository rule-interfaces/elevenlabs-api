import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportKnowledgeGapParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ReportKnowledgeGapParams.SmbToolType.reportKnowledgeGap)
        public let smbToolType: ElevenLabs.ReportKnowledgeGapParams.SmbToolType

        public init() {
            self.smbToolType = .reportKnowledgeGap
        }

        private init(smbToolType: ElevenLabs.ReportKnowledgeGapParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ReportKnowledgeGapParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ReportKnowledgeGapParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reportKnowledgeGap = "report_knowledge_gap"
    }
}
