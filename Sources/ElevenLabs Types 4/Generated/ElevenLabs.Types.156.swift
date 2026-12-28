public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAnalysisResult: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String
        public var contentType: String?
        public var overallPacing: String?
        public var subjects: [ElevenLabs.VideoSubject]?
        public var segments: [ElevenLabs.VideoSegment]?
        public var keyMoments: [ElevenLabs.VideoKeyMoment]?

        public init(
            title: String,
            description: String,
            contentType: String? = nil,
            overallPacing: String? = nil,
            subjects: [ElevenLabs.VideoSubject]? = nil,
            segments: [ElevenLabs.VideoSegment]? = nil,
            keyMoments: [ElevenLabs.VideoKeyMoment]? = nil
        ) {
            self.title = title
            self.description = description
            self.contentType = contentType
            self.overallPacing = overallPacing
            self.subjects = subjects
            self.segments = segments
            self.keyMoments = keyMoments
        }
    }
}
