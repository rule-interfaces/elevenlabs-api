public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MusicUploadResponse: Hashable, Sendable, JSON.Coded {
        public var songId: String
        public var compositionPlan: ElevenLabs.MusicUploadResponse.CompositionPlan?
        public var wordsTimestamps: [ElevenLabs.WordTimestamp]?
        public var waveformVisual: [Int64]?

        public init(songId: String, compositionPlan: ElevenLabs.MusicUploadResponse.CompositionPlan? = nil, wordsTimestamps: [ElevenLabs.WordTimestamp]? = nil, waveformVisual: [Int64]? = nil) {
            self.songId = songId
            self.compositionPlan = compositionPlan
            self.wordsTimestamps = wordsTimestamps
            self.waveformVisual = waveformVisual
        }
    }
}

extension ElevenLabs.MusicUploadResponse.CompositionPlan {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["positive_global_styles", "negative_global_styles", "sections"]) { return .musicPrompt(try ElevenLabs.MusicPrompt.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["chunks"]) { return .compositionPlan(try ElevenLabs.CompositionPlan.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .musicPrompt(let value): try ElevenLabs.MusicPrompt.coder.json(value)
                case .compositionPlan(let value): try ElevenLabs.CompositionPlan.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.MusicUploadResponse {
    public enum CompositionPlan: Hashable, Sendable, JSON.Coded {
        indirect case musicPrompt(ElevenLabs.MusicPrompt)
        indirect case compositionPlan(ElevenLabs.CompositionPlan)
        case other(JSON)
    }
}
