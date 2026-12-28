public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleResponseModel: Hashable, Sendable, JSON.Coded {
        public var sampleId: String?
        public var fileName: String?
        public var mimeType: String?
        public var sizeBytes: Int64?
        public var hash: String?
        public var durationSecs: Double?
        public var removeBackgroundNoise: Bool?
        public var hasIsolatedAudio: Bool?
        public var hasIsolatedAudioPreview: Bool?
        public var speakerSeparation: ElevenLabs.SpeakerSeparationResponseModel?
        public var trimStart: Int64?
        public var trimEnd: Int64?

        public init(
            sampleId: String? = nil,
            fileName: String? = nil,
            mimeType: String? = nil,
            sizeBytes: Int64? = nil,
            hash: String? = nil,
            durationSecs: Double? = nil,
            removeBackgroundNoise: Bool? = nil,
            hasIsolatedAudio: Bool? = nil,
            hasIsolatedAudioPreview: Bool? = nil,
            speakerSeparation: ElevenLabs.SpeakerSeparationResponseModel? = nil,
            trimStart: Int64? = nil,
            trimEnd: Int64? = nil
        ) {
            self.sampleId = sampleId
            self.fileName = fileName
            self.mimeType = mimeType
            self.sizeBytes = sizeBytes
            self.hash = hash
            self.durationSecs = durationSecs
            self.removeBackgroundNoise = removeBackgroundNoise
            self.hasIsolatedAudio = hasIsolatedAudio
            self.hasIsolatedAudioPreview = hasIsolatedAudioPreview
            self.speakerSeparation = speakerSeparation
            self.trimStart = trimStart
            self.trimEnd = trimEnd
        }
    }
}
