public import ElevenLabs_Types_1
public import JSON

extension ElevenLabs {
    public enum ContentSchema: Hashable, Sendable, JSON.Coded {
        indirect case stringSchema(ElevenLabs.StringSchema)
        indirect case numberSchema(ElevenLabs.NumberSchema)
        indirect case integerSchema(ElevenLabs.IntegerSchema)
        indirect case booleanSchema(ElevenLabs.BooleanSchema)
        indirect case imageSchema(ElevenLabs.ImageSchema)
        indirect case videoSchema(ElevenLabs.VideoSchema)
        indirect case audioSchema(ElevenLabs.AudioSchema)
        indirect case voiceSchema(ElevenLabs.VoiceSchema)
        indirect case objectSchema(ElevenLabs.ObjectSchema)
        indirect case arraySchema(ElevenLabs.ArraySchema)
        case other(JSON)
    }
}

extension ElevenLabs.ContentSchema {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("array") { return .arraySchema(try ElevenLabs.ArraySchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string") { return .stringSchema(try ElevenLabs.StringSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number") { return .numberSchema(try ElevenLabs.NumberSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integer") { return .integerSchema(try ElevenLabs.IntegerSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("boolean") { return .booleanSchema(try ElevenLabs.BooleanSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .imageSchema(try ElevenLabs.ImageSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video") { return .videoSchema(try ElevenLabs.VideoSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("audio") { return .audioSchema(try ElevenLabs.AudioSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("voice") { return .voiceSchema(try ElevenLabs.VoiceSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("object") { return .objectSchema(try ElevenLabs.ObjectSchema.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .stringSchema(let value): try ElevenLabs.StringSchema.coder.json(value)
                case .numberSchema(let value): try ElevenLabs.NumberSchema.coder.json(value)
                case .integerSchema(let value): try ElevenLabs.IntegerSchema.coder.json(value)
                case .booleanSchema(let value): try ElevenLabs.BooleanSchema.coder.json(value)
                case .imageSchema(let value): try ElevenLabs.ImageSchema.coder.json(value)
                case .videoSchema(let value): try ElevenLabs.VideoSchema.coder.json(value)
                case .audioSchema(let value): try ElevenLabs.AudioSchema.coder.json(value)
                case .voiceSchema(let value): try ElevenLabs.VoiceSchema.coder.json(value)
                case .objectSchema(let value): try ElevenLabs.ObjectSchema.coder.json(value)
                case .arraySchema(let value): try ElevenLabs.ArraySchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
