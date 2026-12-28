public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON

extension ElevenLabs {
    public enum LanguagesResponse: Hashable, Sendable, JSON.Coded {
        indirect case pairedLanguagesResponse(ElevenLabs.PairedLanguagesResponse)
        indirect case singleLanguagesResponse(ElevenLabs.SingleLanguagesResponse)
        case other(JSON)
    }
}

extension ElevenLabs.LanguagesResponse {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("pair") { return .pairedLanguagesResponse(try ElevenLabs.PairedLanguagesResponse.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("single") { return .singleLanguagesResponse(try ElevenLabs.SingleLanguagesResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pairedLanguagesResponse(let value): try ElevenLabs.PairedLanguagesResponse.coder.json(value)
                case .singleLanguagesResponse(let value): try ElevenLabs.SingleLanguagesResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
