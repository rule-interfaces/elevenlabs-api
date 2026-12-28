import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetEndFeedbackConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WidgetEndFeedbackConfig.TypeValue.rating)
        public let type: ElevenLabs.WidgetEndFeedbackConfig.TypeValue

        public init() {
            self.type = .rating
        }

        private init(type: ElevenLabs.WidgetEndFeedbackConfig.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.WidgetEndFeedbackConfig.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WidgetEndFeedbackConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rating
    }
}
