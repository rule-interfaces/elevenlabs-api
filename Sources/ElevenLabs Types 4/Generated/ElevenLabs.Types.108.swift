import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerationSourceContext: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GenerationSourceContext.SourceType.generation)
        public let sourceType: ElevenLabs.GenerationSourceContext.SourceType
        public var generationId: String
        public var modelId: String
        public var prompt: String?
        public var modelProvider: String?
        public var generationSessionId: String?
        public var sessionIterationId: String?
        public var modelParameters: JSON?
        public var extendVideo: ElevenLabs.ReferenceVideo?

        public init(
            generationId: String,
            modelId: String,
            prompt: String? = nil,
            modelProvider: String? = nil,
            generationSessionId: String? = nil,
            sessionIterationId: String? = nil,
            modelParameters: JSON? = nil,
            extendVideo: ElevenLabs.ReferenceVideo? = nil
        ) {
            self.generationId = generationId
            self.modelId = modelId
            self.prompt = prompt
            self.modelProvider = modelProvider
            self.generationSessionId = generationSessionId
            self.sessionIterationId = sessionIterationId
            self.modelParameters = modelParameters
            self.extendVideo = extendVideo
            self.sourceType = .generation
        }

        private init(
            sourceType: ElevenLabs.GenerationSourceContext.SourceType,
            generationId: String,
            modelId: String,
            prompt: String?,
            modelProvider: String?,
            generationSessionId: String?,
            sessionIterationId: String?,
            modelParameters: JSON?,
            extendVideo: ElevenLabs.ReferenceVideo?
        ) {
            self.sourceType = sourceType
            self.generationId = generationId
            self.modelId = modelId
            self.prompt = prompt
            self.modelProvider = modelProvider
            self.generationSessionId = generationSessionId
            self.sessionIterationId = sessionIterationId
            self.modelParameters = modelParameters
            self.extendVideo = extendVideo
        }
    }
}

extension ElevenLabs.GenerationSourceContext.SourceType {
    public var description: String { rawValue }
}

extension ElevenLabs.GenerationSourceContext {
    public enum SourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case generation
    }
}
