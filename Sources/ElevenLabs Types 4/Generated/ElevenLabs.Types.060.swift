public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON

extension ElevenLabs {
    public enum ASTNodeInput: Hashable, Sendable, JSON.Coded {
        indirect case astStringNodeInput(ElevenLabs.ASTStringNodeInput)
        indirect case astNumberNodeInput(ElevenLabs.ASTNumberNodeInput)
        indirect case astBooleanNodeInput(ElevenLabs.ASTBooleanNodeInput)
        indirect case astNullNodeInput(ElevenLabs.ASTNullNodeInput)
        indirect case any(ElevenLabs.ASTLLMNodeInput)
        indirect case astDynamicVariableNodeInput(ElevenLabs.ASTDynamicVariableNodeInput)
        indirect case astorOperatorNodeInput(ElevenLabs.ASTOrOperatorNodeInput)
        indirect case astAndOperatorNodeInput(ElevenLabs.ASTAndOperatorNodeInput)
        indirect case astEqualsOperatorNodeInput(ElevenLabs.ASTEqualsOperatorNodeInput)
        indirect case astNotEqualsOperatorNodeInput(ElevenLabs.ASTNotEqualsOperatorNodeInput)
        indirect case astGreaterThanOperatorNodeInput(ElevenLabs.ASTGreaterThanOperatorNodeInput)
        indirect case astLessThanOperatorNodeInput(ElevenLabs.ASTLessThanOperatorNodeInput)
        indirect case astGreaterThanOrEqualsOperatorNodeInput(ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput)
        indirect case astLessThanOrEqualsOperatorNodeInput(ElevenLabs.ASTLessThanOrEqualsOperatorNodeInput)
        indirect case astAdditionOperatorNodeInput(ElevenLabs.ASTAdditionOperatorNodeInput)
        indirect case astSubtractionOperatorNodeInput(ElevenLabs.ASTSubtractionOperatorNodeInput)
        indirect case astMultiplicationOperatorNodeInput(ElevenLabs.ASTMultiplicationOperatorNodeInput)
        indirect case astDivisionOperatorNodeInput(ElevenLabs.ASTDivisionOperatorNodeInput)
        indirect case astConditionalOperatorNodeInput(ElevenLabs.ASTConditionalOperatorNodeInput)
        case other(JSON)
    }
}

extension ElevenLabs.ASTNodeInput {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("conditional_operator") { return .astConditionalOperatorNodeInput(try ElevenLabs.ASTConditionalOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("eq_operator") { return .astEqualsOperatorNodeInput(try ElevenLabs.ASTEqualsOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("neq_operator") { return .astNotEqualsOperatorNodeInput(try ElevenLabs.ASTNotEqualsOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gt_operator") { return .astGreaterThanOperatorNodeInput(try ElevenLabs.ASTGreaterThanOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("lt_operator") { return .astLessThanOperatorNodeInput(try ElevenLabs.ASTLessThanOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gte_operator") {
                    return .astGreaterThanOrEqualsOperatorNodeInput(try ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("lte_operator") {
                    return .astLessThanOrEqualsOperatorNodeInput(try ElevenLabs.ASTLessThanOrEqualsOperatorNodeInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("add_operator") { return .astAdditionOperatorNodeInput(try ElevenLabs.ASTAdditionOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sub_operator") { return .astSubtractionOperatorNodeInput(try ElevenLabs.ASTSubtractionOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mul_operator") { return .astMultiplicationOperatorNodeInput(try ElevenLabs.ASTMultiplicationOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("div_operator") { return .astDivisionOperatorNodeInput(try ElevenLabs.ASTDivisionOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string_literal") { return .astStringNodeInput(try ElevenLabs.ASTStringNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number_literal") { return .astNumberNodeInput(try ElevenLabs.ASTNumberNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("boolean_literal") { return .astBooleanNodeInput(try ElevenLabs.ASTBooleanNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dynamic_variable") { return .astDynamicVariableNodeInput(try ElevenLabs.ASTDynamicVariableNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("or_operator") { return .astorOperatorNodeInput(try ElevenLabs.ASTOrOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("and_operator") { return .astAndOperatorNodeInput(try ElevenLabs.ASTAndOperatorNodeInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("null_literal") { return .astNullNodeInput(try ElevenLabs.ASTNullNodeInput.coder.parse(json: json)) }
                if json.isObject { return .any(try ElevenLabs.ASTLLMNodeInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .astStringNodeInput(let value): try ElevenLabs.ASTStringNodeInput.coder.json(value)
                case .astNumberNodeInput(let value): try ElevenLabs.ASTNumberNodeInput.coder.json(value)
                case .astBooleanNodeInput(let value): try ElevenLabs.ASTBooleanNodeInput.coder.json(value)
                case .astNullNodeInput(let value): try ElevenLabs.ASTNullNodeInput.coder.json(value)
                case .any(let value): try ElevenLabs.ASTLLMNodeInput.coder.json(value)
                case .astDynamicVariableNodeInput(let value): try ElevenLabs.ASTDynamicVariableNodeInput.coder.json(value)
                case .astorOperatorNodeInput(let value): try ElevenLabs.ASTOrOperatorNodeInput.coder.json(value)
                case .astAndOperatorNodeInput(let value): try ElevenLabs.ASTAndOperatorNodeInput.coder.json(value)
                case .astEqualsOperatorNodeInput(let value): try ElevenLabs.ASTEqualsOperatorNodeInput.coder.json(value)
                case .astNotEqualsOperatorNodeInput(let value): try ElevenLabs.ASTNotEqualsOperatorNodeInput.coder.json(value)
                case .astGreaterThanOperatorNodeInput(let value): try ElevenLabs.ASTGreaterThanOperatorNodeInput.coder.json(value)
                case .astLessThanOperatorNodeInput(let value): try ElevenLabs.ASTLessThanOperatorNodeInput.coder.json(value)
                case .astGreaterThanOrEqualsOperatorNodeInput(let value): try ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput.coder.json(value)
                case .astLessThanOrEqualsOperatorNodeInput(let value): try ElevenLabs.ASTLessThanOrEqualsOperatorNodeInput.coder.json(value)
                case .astAdditionOperatorNodeInput(let value): try ElevenLabs.ASTAdditionOperatorNodeInput.coder.json(value)
                case .astSubtractionOperatorNodeInput(let value): try ElevenLabs.ASTSubtractionOperatorNodeInput.coder.json(value)
                case .astMultiplicationOperatorNodeInput(let value): try ElevenLabs.ASTMultiplicationOperatorNodeInput.coder.json(value)
                case .astDivisionOperatorNodeInput(let value): try ElevenLabs.ASTDivisionOperatorNodeInput.coder.json(value)
                case .astConditionalOperatorNodeInput(let value): try ElevenLabs.ASTConditionalOperatorNodeInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
