import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Dubbing {
    public struct ResourceStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing {
    public func resource(_ dubbingId: String) -> ElevenLabs.Path.V1.Dubbing.ResourceStep { .init(contract: contract, dubbingId: dubbingId) }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingResource { try await self.contract.v1.dubbing.resource.get(dubbingId: self.dubbingId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func language(language: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.LanguageAddedResponse {
        try await self.contract.v1.dubbing.resource.language(dubbingId: self.dubbingId, ElevenLabsContracts3.V1.Dubbing.Resource.Request.Language(language: language))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func migrateSegments(segmentIds: [String], speakerId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentMigrationResponse {
        try await self.contract.v1.dubbing.resource.migrateSegments(
            dubbingId: self.dubbingId,
            ElevenLabsContracts3.V1.Dubbing.Resource.Request.MigrateSegments(segmentIds: segmentIds, speakerId: speakerId)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func transcribe(segments: [String]) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentTranscriptionResponse {
        try await self.contract.v1.dubbing.resource.transcribe(dubbingId: self.dubbingId, ElevenLabsContracts3.V1.Dubbing.Resource.Request.Transcribe(segments: segments))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func translate(segments: [String], languages: [String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentTranslationResponse {
        try await self.contract.v1.dubbing.resource.translate(dubbingId: self.dubbingId, ElevenLabsContracts3.V1.Dubbing.Resource.Request.Translate(segments: segments, languages: languages))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func dub(segments: [String], languages: [String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentDubResponse {
        try await self.contract.v1.dubbing.resource.dub(dubbingId: self.dubbingId, ElevenLabsContracts3.V1.Dubbing.Resource.Request.Dub(segments: segments, languages: languages))
    }
}
