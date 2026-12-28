import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SfxSourceContext: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SfxSourceContext.SourceType.sfx)
        public let sourceType: ElevenLabs.SfxSourceContext.SourceType
        public var soundGenerationHistoryItemId: String?
        public var text: String?
        public var generationConfig: JSON?

        public init(soundGenerationHistoryItemId: String? = nil, text: String? = nil, generationConfig: JSON? = nil) {
            self.soundGenerationHistoryItemId = soundGenerationHistoryItemId
            self.text = text
            self.generationConfig = generationConfig
            self.sourceType = .sfx
        }

        private init(sourceType: ElevenLabs.SfxSourceContext.SourceType, soundGenerationHistoryItemId: String?, text: String?, generationConfig: JSON?) {
            self.sourceType = sourceType
            self.soundGenerationHistoryItemId = soundGenerationHistoryItemId
            self.text = text
            self.generationConfig = generationConfig
        }
    }
}

extension ElevenLabs.SfxSourceContext.SourceType {
    public var description: String { rawValue }
}

extension ElevenLabs.SfxSourceContext {
    public enum SourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfx
    }
}
