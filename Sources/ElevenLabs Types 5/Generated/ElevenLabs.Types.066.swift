public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON

extension ElevenLabs {
    public enum TextToSpeechGenerationRequest: Hashable, Sendable, JSON.Coded {
        indirect case elevenFlashV25Request(ElevenLabs.ElevenFlashV25Request)
        indirect case elevenMultilingualV2Request(ElevenLabs.ElevenMultilingualV2Request)
        indirect case elevenV3Request(ElevenLabs.ElevenV3Request)
        case other(JSON)
    }
}

extension ElevenLabs.TextToSpeechGenerationRequest {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["model_id"] == .string("eleven_flash_v2_5") { return .elevenFlashV25Request(try ElevenLabs.ElevenFlashV25Request.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("eleven_multilingual_v2") { return .elevenMultilingualV2Request(try ElevenLabs.ElevenMultilingualV2Request.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("eleven_v3") { return .elevenV3Request(try ElevenLabs.ElevenV3Request.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .elevenFlashV25Request(let value): try ElevenLabs.ElevenFlashV25Request.coder.json(value)
                case .elevenMultilingualV2Request(let value): try ElevenLabs.ElevenMultilingualV2Request.coder.json(value)
                case .elevenV3Request(let value): try ElevenLabs.ElevenV3Request.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
