public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionPlan: Hashable, Sendable, JSON.Coded {
        public var chunks: [ElevenLabs.CompositionPlan.Chunks]

        public init(chunks: [ElevenLabs.CompositionPlan.Chunks]) {
            self.chunks = chunks
        }
    }
}

extension ElevenLabs.CompositionPlan.Chunks {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["text", "duration_ms", "positive_styles"]) { return .generationChunkInput(try ElevenLabs.GenerationChunkInput.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["song_id", "range"]) { return .audioRefChunk(try ElevenLabs.AudioRefChunk.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .generationChunkInput(let value): try ElevenLabs.GenerationChunkInput.coder.json(value)
                case .audioRefChunk(let value): try ElevenLabs.AudioRefChunk.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.CompositionPlan {
    public enum Chunks: Hashable, Sendable, JSON.Coded {
        indirect case generationChunkInput(ElevenLabs.GenerationChunkInput)
        indirect case audioRefChunk(ElevenLabs.AudioRefChunk)
        case other(JSON)
    }
}
