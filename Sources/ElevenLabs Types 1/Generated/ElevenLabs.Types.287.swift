import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageDetectionToolResultModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.LanguageDetectionToolResultModel.ResultType.languageDetectionSuccess)
        public let resultType: ElevenLabs.LanguageDetectionToolResultModel.ResultType
        @Absent(ElevenLabs.LanguageDetectionToolResultModel.Status.success)
        public let status: ElevenLabs.LanguageDetectionToolResultModel.Status
        public var reason: String?
        public var language: String?

        public init(reason: String? = nil, language: String? = nil) {
            self.reason = reason
            self.language = language
            self.resultType = .languageDetectionSuccess
            self.status = .success
        }

        private init(resultType: ElevenLabs.LanguageDetectionToolResultModel.ResultType, status: ElevenLabs.LanguageDetectionToolResultModel.Status, reason: String?, language: String?) {
            self.resultType = resultType
            self.status = status
            self.reason = reason
            self.language = language
        }
    }
}

extension ElevenLabs.LanguageDetectionToolResultModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.LanguageDetectionToolResultModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.LanguageDetectionToolResultModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case languageDetectionSuccess = "language_detection_success"
    }
}

extension ElevenLabs.LanguageDetectionToolResultModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
