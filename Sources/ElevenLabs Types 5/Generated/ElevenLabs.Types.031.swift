public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcedureVisibilityInput: Hashable, Sendable, JSON.Coded {
        public var expression: ElevenLabs.ASTNodeInput

        public init(expression: ElevenLabs.ASTNodeInput) {
            self.expression = expression
        }
    }
}
