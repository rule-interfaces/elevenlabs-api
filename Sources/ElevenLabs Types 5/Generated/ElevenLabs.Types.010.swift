public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: Int64
        public var sourceLanguage: String
        public var targetLanguages: [String]
        public var input: ElevenLabs.DubbingMediaReference
        public var speakerTracks: [String: ElevenLabs.SpeakerTrack]
        public var speakerSegments: [String: ElevenLabs.SpeakerSegment]
        public var renders: [String: ElevenLabs.Render]
        public var background: ElevenLabs.DubbingMediaReference?
        public var foreground: ElevenLabs.DubbingMediaReference?

        public init(
            id: String,
            version: Int64,
            sourceLanguage: String,
            targetLanguages: [String],
            input: ElevenLabs.DubbingMediaReference,
            speakerTracks: [String: ElevenLabs.SpeakerTrack],
            speakerSegments: [String: ElevenLabs.SpeakerSegment],
            renders: [String: ElevenLabs.Render],
            background: ElevenLabs.DubbingMediaReference? = nil,
            foreground: ElevenLabs.DubbingMediaReference? = nil
        ) {
            self.id = id
            self.version = version
            self.sourceLanguage = sourceLanguage
            self.targetLanguages = targetLanguages
            self.input = input
            self.speakerTracks = speakerTracks
            self.speakerSegments = speakerSegments
            self.renders = renders
            self.background = background
            self.foreground = foreground
        }
    }
}
