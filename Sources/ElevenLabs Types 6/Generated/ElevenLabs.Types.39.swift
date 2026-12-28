public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON

extension ElevenLabs {
    public enum VideoGenerationRequest: Hashable, Sendable, JSON.Coded {
        indirect case creatifyAuroraRequest(ElevenLabs.CreatifyAuroraRequest)
        indirect case creatifyAurora2Request(ElevenLabs.CreatifyAurora2Request)
        indirect case veo31Request(ElevenLabs.Veo31Request)
        indirect case veo31FastRequest(ElevenLabs.Veo31FastRequest)
        indirect case bytedanceSeedance2Request(ElevenLabs.BytedanceSeedance2Request)
        indirect case bytedanceSeedance2FastRequest(ElevenLabs.BytedanceSeedance2FastRequest)
        indirect case bytedanceSeedance2MiniRequest(ElevenLabs.BytedanceSeedance2MiniRequest)
        indirect case bytedanceSeedance25Request(ElevenLabs.BytedanceSeedance25Request)
        case other(JSON)
    }
}

extension ElevenLabs.VideoGenerationRequest {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["model_id"] == .string("creatify-aurora") { return .creatifyAuroraRequest(try ElevenLabs.CreatifyAuroraRequest.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("creatify-aurora-2") { return .creatifyAurora2Request(try ElevenLabs.CreatifyAurora2Request.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("veo-3.1-generate-001") { return .veo31Request(try ElevenLabs.Veo31Request.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("veo-3.1-fast-generate-001") { return .veo31FastRequest(try ElevenLabs.Veo31FastRequest.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("bytedance-seedance-v2") { return .bytedanceSeedance2Request(try ElevenLabs.BytedanceSeedance2Request.coder.parse(json: json)) }
                if json.isObject && json["model_id"] == .string("bytedance-seedance-v2-fast") {
                    return .bytedanceSeedance2FastRequest(try ElevenLabs.BytedanceSeedance2FastRequest.coder.parse(json: json))
                }
                if json.isObject && json["model_id"] == .string("bytedance-seedance-v2-mini") {
                    return .bytedanceSeedance2MiniRequest(try ElevenLabs.BytedanceSeedance2MiniRequest.coder.parse(json: json))
                }
                if json.isObject && json["model_id"] == .string("bytedance-seedance-v2.5") { return .bytedanceSeedance25Request(try ElevenLabs.BytedanceSeedance25Request.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .creatifyAuroraRequest(let value): try ElevenLabs.CreatifyAuroraRequest.coder.json(value)
                case .creatifyAurora2Request(let value): try ElevenLabs.CreatifyAurora2Request.coder.json(value)
                case .veo31Request(let value): try ElevenLabs.Veo31Request.coder.json(value)
                case .veo31FastRequest(let value): try ElevenLabs.Veo31FastRequest.coder.json(value)
                case .bytedanceSeedance2Request(let value): try ElevenLabs.BytedanceSeedance2Request.coder.json(value)
                case .bytedanceSeedance2FastRequest(let value): try ElevenLabs.BytedanceSeedance2FastRequest.coder.json(value)
                case .bytedanceSeedance2MiniRequest(let value): try ElevenLabs.BytedanceSeedance2MiniRequest.coder.json(value)
                case .bytedanceSeedance25Request(let value): try ElevenLabs.BytedanceSeedance25Request.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
