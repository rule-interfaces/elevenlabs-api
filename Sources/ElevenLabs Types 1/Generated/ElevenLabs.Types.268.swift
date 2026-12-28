public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerationReference: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.GenerationReference.TypeValue
        public var generationId: String

        public init(generationId: String) {
            self.generationId = generationId
            self.type = .generation
        }

        private init(type: ElevenLabs.GenerationReference.TypeValue, generationId: String) {
            self.type = type
            self.generationId = generationId
        }
    }
}

extension ElevenLabs.GenerationReference.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GenerationReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case generation
    }
}
