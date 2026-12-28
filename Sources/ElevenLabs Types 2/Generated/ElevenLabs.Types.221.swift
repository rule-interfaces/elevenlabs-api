import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitTestGuardrailTriggerEvaluationModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UnitTestGuardrailTriggerEvaluationModel.TypeValue.any)
        public let type: ElevenLabs.UnitTestGuardrailTriggerEvaluationModel.TypeValue

        public init() {
            self.type = .any
        }

        private init(type: ElevenLabs.UnitTestGuardrailTriggerEvaluationModel.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.UnitTestGuardrailTriggerEvaluationModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.UnitTestGuardrailTriggerEvaluationModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case any
    }
}
