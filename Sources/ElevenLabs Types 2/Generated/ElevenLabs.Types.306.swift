public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoSegment: Hashable, Sendable, JSON.Coded {
        public var startMs: Int64
        public var endMs: Int64
        public var description: String
        public var subjects: [String]?
        public var shotType: String?
        public var cameraMovement: String?
        public var transitionIn: String?
        public var hasSpeech: Bool?
        public var hasMusic: Bool?
        public var pacing: String?

        public init(
            startMs: Int64,
            endMs: Int64,
            description: String,
            subjects: [String]? = nil,
            shotType: String? = nil,
            cameraMovement: String? = nil,
            transitionIn: String? = nil,
            hasSpeech: Bool? = nil,
            hasMusic: Bool? = nil,
            pacing: String? = nil
        ) {
            self.startMs = startMs
            self.endMs = endMs
            self.description = description
            self.subjects = subjects
            self.shotType = shotType
            self.cameraMovement = cameraMovement
            self.transitionIn = transitionIn
            self.hasSpeech = hasSpeech
            self.hasMusic = hasMusic
            self.pacing = pacing
        }
    }
}
