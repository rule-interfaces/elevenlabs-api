public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON

extension ElevenLabs {
    public enum TemplateRunInput: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case any(ElevenLabs.TemplateInputReference)
        indirect case list([ElevenLabs.TemplateRunInput])
        case other(JSON)
    }
}

extension ElevenLabs.TemplateRunInput {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .any(try ElevenLabs.TemplateInputReference.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(ElevenLabs.TemplateRunInput.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .any(let value): try ElevenLabs.TemplateInputReference.coder.json(value)
                case .list(let value): try JSON.Array(ElevenLabs.TemplateRunInput.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
