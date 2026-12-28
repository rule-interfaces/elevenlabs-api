public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageAnalysisResult: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String
        public var contentType: String?
        public var moodAndStyle: String?
        public var compositionNotes: String?
        public var visibleText: String?
        public var subjects: [ElevenLabs.ImageSubject]?

        public init(
            title: String,
            description: String,
            contentType: String? = nil,
            moodAndStyle: String? = nil,
            compositionNotes: String? = nil,
            visibleText: String? = nil,
            subjects: [ElevenLabs.ImageSubject]? = nil
        ) {
            self.title = title
            self.description = description
            self.contentType = contentType
            self.moodAndStyle = moodAndStyle
            self.compositionNotes = compositionNotes
            self.visibleText = visibleText
            self.subjects = subjects
        }
    }
}
