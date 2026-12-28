public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON

extension ElevenLabs {
    public enum VideoReference: Hashable, Sendable, JSON.Coded {
        indirect case generationReference(ElevenLabs.GenerationReference)
        indirect case staticAssetReference(ElevenLabs.StaticAssetReference)
        indirect case inlineVideoReference(ElevenLabs.InlineVideoReference)
        case other(JSON)
    }
}

extension ElevenLabs.VideoReference {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("inline_base64") { return .inlineVideoReference(try ElevenLabs.InlineVideoReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("generation") { return .generationReference(try ElevenLabs.GenerationReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("asset") { return .staticAssetReference(try ElevenLabs.StaticAssetReference.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .generationReference(let value): try ElevenLabs.GenerationReference.coder.json(value)
                case .staticAssetReference(let value): try ElevenLabs.StaticAssetReference.coder.json(value)
                case .inlineVideoReference(let value): try ElevenLabs.InlineVideoReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
