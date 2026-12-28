public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeakerTrack: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var mediaRef: ElevenLabs.DubbingMediaReference
        public var speakerName: String
        public var voices: [String: String]
        public var segments: [String]

        public init(id: String, mediaRef: ElevenLabs.DubbingMediaReference, speakerName: String, voices: [String: String], segments: [String]) {
            self.id = id
            self.mediaRef = mediaRef
            self.speakerName = speakerName
            self.voices = voices
            self.segments = segments
        }
    }
}
