public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcedureVisibilityOutput: Hashable, Sendable, JSON.Coded {
        public var expression: ElevenLabs.ASTNodeOutput

        public init(expression: ElevenLabs.ASTNodeOutput) {
            self.expression = expression
        }
    }
}
