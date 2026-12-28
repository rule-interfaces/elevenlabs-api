public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON

extension ElevenLabs {
    public enum ImageGenerationRequest: Hashable, Sendable, JSON.Coded {
        indirect case gptImage1Request(ElevenLabs.GPTImage1Request)
        indirect case gptImage15Request(ElevenLabs.GPTImage15Request)
        indirect case gptImage2Request(ElevenLabs.GPTImage2Request)
        indirect case gptImage25SunburstRequest(ElevenLabs.GPTImage25SunburstRequest)
        indirect case gptImage25FlareRequest(ElevenLabs.GPTImage25FlareRequest)
        indirect case gptImage26SunburstRequest(ElevenLabs.GPTImage26SunburstRequest)
        indirect case gptImage26FlareRequest(ElevenLabs.GPTImage26FlareRequest)
        indirect case gemini25FlashImageRequest(ElevenLabs.Gemini25FlashImageRequest)
        indirect case gemini3ProImageRequest(ElevenLabs.Gemini3ProImageRequest)
        indirect case gemini31FlashImageRequest(ElevenLabs.Gemini31FlashImageRequest)
        indirect case gemini31FlashLiteImageRequest(ElevenLabs.Gemini31FlashLiteImageRequest)
        indirect case bytedanceSeedream5LiteRequest(ElevenLabs.BytedanceSeedream5LiteRequest)
        indirect case bytedanceSeedream5ProRequest(ElevenLabs.BytedanceSeedream5ProRequest)
        case other(JSON)
    }
}

extension ElevenLabs.ImageGenerationRequest {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["model_id"] == .string("gemini-3.1-flash-lite-image") && json["resolution"] == .string("1K") {
                    return .gemini31FlashLiteImageRequest(try ElevenLabs.Gemini31FlashLiteImageRequest.coder.parse(json: json))
                }
                if json.isObject && json["model_id"] == .string("gpt-image-1") { return .gptImage1Request(try ElevenLabs.GPTImage1Request.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("gpt-image-1.5") { return .gptImage15Request(try ElevenLabs.GPTImage15Request.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("gpt-image-2") { return .gptImage2Request(try ElevenLabs.GPTImage2Request.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("gpt-image-2.5-sunburst") { return .gptImage25SunburstRequest(try ElevenLabs.GPTImage25SunburstRequest.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("gpt-image-2.5-flare") { return .gptImage25FlareRequest(try ElevenLabs.GPTImage25FlareRequest.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("gpt-image-2.6-sunburst") { return .gptImage26SunburstRequest(try ElevenLabs.GPTImage26SunburstRequest.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("gpt-image-2.6-flare") { return .gptImage26FlareRequest(try ElevenLabs.GPTImage26FlareRequest.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("gemini-2.5-flash-image") { return .gemini25FlashImageRequest(try ElevenLabs.Gemini25FlashImageRequest.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("gemini-3-pro-image") { return .gemini3ProImageRequest(try ElevenLabs.Gemini3ProImageRequest.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("gemini-3.1-flash-image") { return .gemini31FlashImageRequest(try ElevenLabs.Gemini31FlashImageRequest.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("bytedance-seedream-5-lite") {
                    return .bytedanceSeedream5LiteRequest(try ElevenLabs.BytedanceSeedream5LiteRequest.coder.parse(json: json))
                }
                if json.isObject && json["model_id"] == .string("bytedance-seedream-5-pro") {
                    return .bytedanceSeedream5ProRequest(try ElevenLabs.BytedanceSeedream5ProRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .gptImage1Request(let value): try ElevenLabs.GPTImage1Request.coder.json(value)
                case .gptImage15Request(let value): try ElevenLabs.GPTImage15Request.coder.json(value)
                case .gptImage2Request(let value): try ElevenLabs.GPTImage2Request.coder.json(value)
                case .gptImage25SunburstRequest(let value): try ElevenLabs.GPTImage25SunburstRequest.coder.json(value)
                case .gptImage25FlareRequest(let value): try ElevenLabs.GPTImage25FlareRequest.coder.json(value)
                case .gptImage26SunburstRequest(let value): try ElevenLabs.GPTImage26SunburstRequest.coder.json(value)
                case .gptImage26FlareRequest(let value): try ElevenLabs.GPTImage26FlareRequest.coder.json(value)
                case .gemini25FlashImageRequest(let value): try ElevenLabs.Gemini25FlashImageRequest.coder.json(value)
                case .gemini3ProImageRequest(let value): try ElevenLabs.Gemini3ProImageRequest.coder.json(value)
                case .gemini31FlashImageRequest(let value): try ElevenLabs.Gemini31FlashImageRequest.coder.json(value)
                case .gemini31FlashLiteImageRequest(let value): try ElevenLabs.Gemini31FlashLiteImageRequest.coder.json(value)
                case .bytedanceSeedream5LiteRequest(let value): try ElevenLabs.BytedanceSeedream5LiteRequest.coder.json(value)
                case .bytedanceSeedream5ProRequest(let value): try ElevenLabs.BytedanceSeedream5ProRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
