public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchSuccessResponseModelAnalysisItemAttachmentResultData: Hashable, Sendable, JSON.Coded {
        public let status: ElevenLabs.BatchSuccessResponseModelAnalysisItemAttachmentResultData.Status
        public var data: ElevenLabs.AnalysisItemAttachmentResultData

        public init(data: ElevenLabs.AnalysisItemAttachmentResultData) {
            self.data = data
            self.status = .success
        }

        private init(status: ElevenLabs.BatchSuccessResponseModelAnalysisItemAttachmentResultData.Status, data: ElevenLabs.AnalysisItemAttachmentResultData) {
            self.status = status
            self.data = data
        }
    }
}

extension ElevenLabs.BatchSuccessResponseModelAnalysisItemAttachmentResultData.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.BatchSuccessResponseModelAnalysisItemAttachmentResultData {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
