public import ElevenLabs_Types_1
public import JSON

extension ElevenLabs {
    public enum MediaGenerationResponse: Hashable, Sendable, JSON.Coded {
        indirect case mediaGenerationInProgressResponse(ElevenLabs.MediaGenerationInProgressResponse)
        indirect case mediaGenerationCompletedResponse(ElevenLabs.MediaGenerationCompletedResponse)
        indirect case mediaGenerationFailedResponse(ElevenLabs.MediaGenerationFailedResponse)
        case other(JSON)
    }
}

extension ElevenLabs.MediaGenerationResponse {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("completed") { return .mediaGenerationCompletedResponse(try ElevenLabs.MediaGenerationCompletedResponse.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("failed") { return .mediaGenerationFailedResponse(try ElevenLabs.MediaGenerationFailedResponse.coder.parse(json: json)) }
                if json.isObject && (json["status"] == .string("generating") || json["status"] == .string("pending")) {
                    return .mediaGenerationInProgressResponse(try ElevenLabs.MediaGenerationInProgressResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mediaGenerationInProgressResponse(let value): try ElevenLabs.MediaGenerationInProgressResponse.coder.json(value)
                case .mediaGenerationCompletedResponse(let value): try ElevenLabs.MediaGenerationCompletedResponse.coder.json(value)
                case .mediaGenerationFailedResponse(let value): try ElevenLabs.MediaGenerationFailedResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
