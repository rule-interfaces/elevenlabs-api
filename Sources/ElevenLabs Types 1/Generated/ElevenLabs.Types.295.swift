import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailClassifierVerdict: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GuardrailClassifierVerdict.TypeValue.classifier)
        public let type: ElevenLabs.GuardrailClassifierVerdict.TypeValue
        public var score: Double
        public var threshold: Double

        public init(score: Double, threshold: Double) {
            self.score = score
            self.threshold = threshold
            self.type = .classifier
        }

        private init(type: ElevenLabs.GuardrailClassifierVerdict.TypeValue, score: Double, threshold: Double) {
            self.type = type
            self.score = score
            self.threshold = threshold
        }
    }
}

extension ElevenLabs.GuardrailClassifierVerdict.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GuardrailClassifierVerdict {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case classifier
    }
}
