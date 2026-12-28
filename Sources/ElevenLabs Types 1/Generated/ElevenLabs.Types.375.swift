import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAnalyticsSummaryParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetAnalyticsSummaryParams.SmbToolType.getAnalyticsSummary)
        public let smbToolType: ElevenLabs.GetAnalyticsSummaryParams.SmbToolType

        public init() {
            self.smbToolType = .getAnalyticsSummary
        }

        private init(smbToolType: ElevenLabs.GetAnalyticsSummaryParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.GetAnalyticsSummaryParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetAnalyticsSummaryParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getAnalyticsSummary = "get_analytics_summary"
    }
}
