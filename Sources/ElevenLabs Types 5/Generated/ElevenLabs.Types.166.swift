public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON

extension ElevenLabs {
    public enum OrderItemRequestOutput: Hashable, Sendable, JSON.Coded {
        indirect case dubOrderItemRequest(ElevenLabs.DubOrderItemRequest)
        indirect case subtitleOrderItemRequest(ElevenLabs.SubtitleOrderItemRequest)
        indirect case transcriptionOrderItemRequest(ElevenLabs.TranscriptionOrderItemRequest)
        case other(JSON)
    }
}

extension ElevenLabs.OrderItemRequestOutput {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("dub") { return .dubOrderItemRequest(try ElevenLabs.DubOrderItemRequest.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("subtitles") { return .subtitleOrderItemRequest(try ElevenLabs.SubtitleOrderItemRequest.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("transcription") { return .transcriptionOrderItemRequest(try ElevenLabs.TranscriptionOrderItemRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dubOrderItemRequest(let value): try ElevenLabs.DubOrderItemRequest.coder.json(value)
                case .subtitleOrderItemRequest(let value): try ElevenLabs.SubtitleOrderItemRequest.coder.json(value)
                case .transcriptionOrderItemRequest(let value): try ElevenLabs.TranscriptionOrderItemRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
