public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioAnalysisResult: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String
        public var contentType: String?
        public var overallPacing: String?
        public var segments: [ElevenLabs.AudioSegment]?
        public var keyMoments: [ElevenLabs.AudioKeyMoment]?

        public init(
            title: String,
            description: String,
            contentType: String? = nil,
            overallPacing: String? = nil,
            segments: [ElevenLabs.AudioSegment]? = nil,
            keyMoments: [ElevenLabs.AudioKeyMoment]? = nil
        ) {
            self.title = title
            self.description = description
            self.contentType = contentType
            self.overallPacing = overallPacing
            self.segments = segments
            self.keyMoments = keyMoments
        }
    }
}
