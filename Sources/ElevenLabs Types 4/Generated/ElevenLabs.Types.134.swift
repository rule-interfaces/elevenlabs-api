public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON

extension ElevenLabs {
    public enum ASTNodeOutput: Hashable, Sendable, JSON.Coded {
        indirect case astStringNodeOutput(ElevenLabs.ASTStringNodeOutput)
        indirect case astNumberNodeOutput(ElevenLabs.ASTNumberNodeOutput)
        indirect case astBooleanNodeOutput(ElevenLabs.ASTBooleanNodeOutput)
        indirect case astNullNodeOutput(ElevenLabs.ASTNullNodeOutput)
        indirect case astllmNodeOutput(ElevenLabs.ASTLLMNodeOutput)
        indirect case astDynamicVariableNodeOutput(ElevenLabs.ASTDynamicVariableNodeOutput)
        indirect case astorOperatorNodeOutput(ElevenLabs.ASTOrOperatorNodeOutput)
        indirect case astAndOperatorNodeOutput(ElevenLabs.ASTAndOperatorNodeOutput)
        indirect case astEqualsOperatorNodeOutput(ElevenLabs.ASTEqualsOperatorNodeOutput)
        indirect case astNotEqualsOperatorNodeOutput(ElevenLabs.ASTNotEqualsOperatorNodeOutput)
        indirect case astGreaterThanOperatorNodeOutput(ElevenLabs.ASTGreaterThanOperatorNodeOutput)
        indirect case astLessThanOperatorNodeOutput(ElevenLabs.ASTLessThanOperatorNodeOutput)
        indirect case astGreaterThanOrEqualsOperatorNodeOutput(ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeOutput)
        indirect case astLessThanOrEqualsOperatorNodeOutput(ElevenLabs.ASTLessThanOrEqualsOperatorNodeOutput)
        indirect case astAdditionOperatorNodeOutput(ElevenLabs.ASTAdditionOperatorNodeOutput)
        indirect case astSubtractionOperatorNodeOutput(ElevenLabs.ASTSubtractionOperatorNodeOutput)
        indirect case astMultiplicationOperatorNodeOutput(ElevenLabs.ASTMultiplicationOperatorNodeOutput)
        indirect case astDivisionOperatorNodeOutput(ElevenLabs.ASTDivisionOperatorNodeOutput)
        indirect case astConditionalOperatorNodeOutput(ElevenLabs.ASTConditionalOperatorNodeOutput)
        case other(JSON)
    }
}

extension ElevenLabs.ASTNodeOutput {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("conditional_operator") {
                    return .astConditionalOperatorNodeOutput(try ElevenLabs.ASTConditionalOperatorNodeOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("llm") { return .astllmNodeOutput(try ElevenLabs.ASTLLMNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("eq_operator") { return .astEqualsOperatorNodeOutput(try ElevenLabs.ASTEqualsOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("neq_operator") { return .astNotEqualsOperatorNodeOutput(try ElevenLabs.ASTNotEqualsOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gt_operator") { return .astGreaterThanOperatorNodeOutput(try ElevenLabs.ASTGreaterThanOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("lt_operator") { return .astLessThanOperatorNodeOutput(try ElevenLabs.ASTLessThanOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gte_operator") {
                    return .astGreaterThanOrEqualsOperatorNodeOutput(try ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("lte_operator") {
                    return .astLessThanOrEqualsOperatorNodeOutput(try ElevenLabs.ASTLessThanOrEqualsOperatorNodeOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("add_operator") { return .astAdditionOperatorNodeOutput(try ElevenLabs.ASTAdditionOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sub_operator") { return .astSubtractionOperatorNodeOutput(try ElevenLabs.ASTSubtractionOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mul_operator") { return .astMultiplicationOperatorNodeOutput(try ElevenLabs.ASTMultiplicationOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("div_operator") { return .astDivisionOperatorNodeOutput(try ElevenLabs.ASTDivisionOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string_literal") { return .astStringNodeOutput(try ElevenLabs.ASTStringNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number_literal") { return .astNumberNodeOutput(try ElevenLabs.ASTNumberNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("boolean_literal") { return .astBooleanNodeOutput(try ElevenLabs.ASTBooleanNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dynamic_variable") { return .astDynamicVariableNodeOutput(try ElevenLabs.ASTDynamicVariableNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("or_operator") { return .astorOperatorNodeOutput(try ElevenLabs.ASTOrOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("and_operator") { return .astAndOperatorNodeOutput(try ElevenLabs.ASTAndOperatorNodeOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("null_literal") { return .astNullNodeOutput(try ElevenLabs.ASTNullNodeOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .astStringNodeOutput(let value): try ElevenLabs.ASTStringNodeOutput.coder.json(value)
                case .astNumberNodeOutput(let value): try ElevenLabs.ASTNumberNodeOutput.coder.json(value)
                case .astBooleanNodeOutput(let value): try ElevenLabs.ASTBooleanNodeOutput.coder.json(value)
                case .astNullNodeOutput(let value): try ElevenLabs.ASTNullNodeOutput.coder.json(value)
                case .astllmNodeOutput(let value): try ElevenLabs.ASTLLMNodeOutput.coder.json(value)
                case .astDynamicVariableNodeOutput(let value): try ElevenLabs.ASTDynamicVariableNodeOutput.coder.json(value)
                case .astorOperatorNodeOutput(let value): try ElevenLabs.ASTOrOperatorNodeOutput.coder.json(value)
                case .astAndOperatorNodeOutput(let value): try ElevenLabs.ASTAndOperatorNodeOutput.coder.json(value)
                case .astEqualsOperatorNodeOutput(let value): try ElevenLabs.ASTEqualsOperatorNodeOutput.coder.json(value)
                case .astNotEqualsOperatorNodeOutput(let value): try ElevenLabs.ASTNotEqualsOperatorNodeOutput.coder.json(value)
                case .astGreaterThanOperatorNodeOutput(let value): try ElevenLabs.ASTGreaterThanOperatorNodeOutput.coder.json(value)
                case .astLessThanOperatorNodeOutput(let value): try ElevenLabs.ASTLessThanOperatorNodeOutput.coder.json(value)
                case .astGreaterThanOrEqualsOperatorNodeOutput(let value): try ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeOutput.coder.json(value)
                case .astLessThanOrEqualsOperatorNodeOutput(let value): try ElevenLabs.ASTLessThanOrEqualsOperatorNodeOutput.coder.json(value)
                case .astAdditionOperatorNodeOutput(let value): try ElevenLabs.ASTAdditionOperatorNodeOutput.coder.json(value)
                case .astSubtractionOperatorNodeOutput(let value): try ElevenLabs.ASTSubtractionOperatorNodeOutput.coder.json(value)
                case .astMultiplicationOperatorNodeOutput(let value): try ElevenLabs.ASTMultiplicationOperatorNodeOutput.coder.json(value)
                case .astDivisionOperatorNodeOutput(let value): try ElevenLabs.ASTDivisionOperatorNodeOutput.coder.json(value)
                case .astConditionalOperatorNodeOutput(let value): try ElevenLabs.ASTConditionalOperatorNodeOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
