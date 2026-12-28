import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageDetectionToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.LanguageDetectionToolConfig.SystemToolType.languageDetection)
        public let systemToolType: ElevenLabs.LanguageDetectionToolConfig.SystemToolType
        public var onlyAtConversationStart: Bool?

        public init(onlyAtConversationStart: Bool? = nil) {
            self.onlyAtConversationStart = onlyAtConversationStart
            self.systemToolType = .languageDetection
        }

        private init(systemToolType: ElevenLabs.LanguageDetectionToolConfig.SystemToolType, onlyAtConversationStart: Bool?) {
            self.systemToolType = systemToolType
            self.onlyAtConversationStart = onlyAtConversationStart
        }
    }
}

extension ElevenLabs.LanguageDetectionToolConfig.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.LanguageDetectionToolConfig {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case languageDetection = "language_detection"
    }
}
