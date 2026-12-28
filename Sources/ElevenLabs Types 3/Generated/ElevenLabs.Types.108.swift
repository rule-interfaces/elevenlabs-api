public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON

extension ElevenLabs {
    public enum TemplateOutput: Hashable, Sendable, JSON.Coded {
        indirect case templateImageOutput(ElevenLabs.TemplateImageOutput)
        indirect case templateVideoOutput(ElevenLabs.TemplateVideoOutput)
        indirect case templateAudioOutput(ElevenLabs.TemplateAudioOutput)
        indirect case templateStringOutput(ElevenLabs.TemplateStringOutput)
        indirect case templateIntegerOutput(ElevenLabs.TemplateIntegerOutput)
        indirect case templateNumberOutput(ElevenLabs.TemplateNumberOutput)
        indirect case templateBooleanOutput(ElevenLabs.TemplateBooleanOutput)
        indirect case templateArrayOutput(ElevenLabs.TemplateArrayOutput)
        indirect case templateObjectOutput(ElevenLabs.TemplateObjectOutput)
        case other(JSON)
    }
}

extension ElevenLabs.TemplateOutput {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("array") { return .templateArrayOutput(try ElevenLabs.TemplateArrayOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .templateImageOutput(try ElevenLabs.TemplateImageOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video") { return .templateVideoOutput(try ElevenLabs.TemplateVideoOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("audio") { return .templateAudioOutput(try ElevenLabs.TemplateAudioOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string") { return .templateStringOutput(try ElevenLabs.TemplateStringOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integer") { return .templateIntegerOutput(try ElevenLabs.TemplateIntegerOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number") { return .templateNumberOutput(try ElevenLabs.TemplateNumberOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("boolean") { return .templateBooleanOutput(try ElevenLabs.TemplateBooleanOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("object") { return .templateObjectOutput(try ElevenLabs.TemplateObjectOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .templateImageOutput(let value): try ElevenLabs.TemplateImageOutput.coder.json(value)
                case .templateVideoOutput(let value): try ElevenLabs.TemplateVideoOutput.coder.json(value)
                case .templateAudioOutput(let value): try ElevenLabs.TemplateAudioOutput.coder.json(value)
                case .templateStringOutput(let value): try ElevenLabs.TemplateStringOutput.coder.json(value)
                case .templateIntegerOutput(let value): try ElevenLabs.TemplateIntegerOutput.coder.json(value)
                case .templateNumberOutput(let value): try ElevenLabs.TemplateNumberOutput.coder.json(value)
                case .templateBooleanOutput(let value): try ElevenLabs.TemplateBooleanOutput.coder.json(value)
                case .templateArrayOutput(let value): try ElevenLabs.TemplateArrayOutput.coder.json(value)
                case .templateObjectOutput(let value): try ElevenLabs.TemplateObjectOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
