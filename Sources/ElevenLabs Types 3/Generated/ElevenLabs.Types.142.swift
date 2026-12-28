public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON

extension ElevenLabs {
    public enum ImageReference: Hashable, Sendable, JSON.Coded {
        indirect case generationReference(ElevenLabs.GenerationReference)
        indirect case staticAssetReference(ElevenLabs.StaticAssetReference)
        indirect case inlineImageReference(ElevenLabs.InlineImageReference)
        case other(JSON)
    }
}

extension ElevenLabs.ImageReference {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("inline_base64") { return .inlineImageReference(try ElevenLabs.InlineImageReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("generation") { return .generationReference(try ElevenLabs.GenerationReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("asset") { return .staticAssetReference(try ElevenLabs.StaticAssetReference.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .generationReference(let value): try ElevenLabs.GenerationReference.coder.json(value)
                case .staticAssetReference(let value): try ElevenLabs.StaticAssetReference.coder.json(value)
                case .inlineImageReference(let value): try ElevenLabs.InlineImageReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
