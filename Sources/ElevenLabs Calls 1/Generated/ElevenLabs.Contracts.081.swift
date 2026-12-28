public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript {
    public struct Segment: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let languageId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript {
    public var segment: ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.Segment { .init(contract: contract, projectId: projectId, languageId: languageId) }
}
