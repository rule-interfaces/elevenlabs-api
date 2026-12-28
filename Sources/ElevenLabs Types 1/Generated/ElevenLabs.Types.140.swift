import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumericUniformScoring: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.NumericUniformScoring.Mode.numericUniform)
        public let mode: ElevenLabs.NumericUniformScoring.Mode
        public var maxScore: Int64
        public var instructions: String?

        public init(maxScore: Int64, instructions: String? = nil) {
            self.maxScore = maxScore
            self.instructions = instructions
            self.mode = .numericUniform
        }

        private init(mode: ElevenLabs.NumericUniformScoring.Mode, maxScore: Int64, instructions: String?) {
            self.mode = mode
            self.maxScore = maxScore
            self.instructions = instructions
        }
    }
}

extension ElevenLabs.NumericUniformScoring.Mode {
    public var description: String { rawValue }
}

extension ElevenLabs.NumericUniformScoring {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numericUniform = "numeric_uniform"
    }
}
