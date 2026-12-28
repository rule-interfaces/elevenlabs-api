public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadMetadataChapterDBModel: Hashable, Sendable, JSON.Coded {
        public var chapterName: String
        public var wordCount: Int64
        public var charCount: Int64
        public var startingCharOffset: Int64
        public var hasParsedHtml: Bool?
        public var hasSummary: Bool?
        public var durationSeconds: Double?
        public var fileNumber: String?
        public var isFallbackName: Bool?
        public var chapterId: String?

        public init(
            chapterName: String,
            wordCount: Int64,
            charCount: Int64,
            startingCharOffset: Int64,
            hasParsedHtml: Bool? = nil,
            hasSummary: Bool? = nil,
            durationSeconds: Double? = nil,
            fileNumber: String? = nil,
            isFallbackName: Bool? = nil,
            chapterId: String? = nil
        ) {
            self.chapterName = chapterName
            self.wordCount = wordCount
            self.charCount = charCount
            self.startingCharOffset = startingCharOffset
            self.hasParsedHtml = hasParsedHtml
            self.hasSummary = hasSummary
            self.durationSeconds = durationSeconds
            self.fileNumber = fileNumber
            self.isFallbackName = isFallbackName
            self.chapterId = chapterId
        }
    }
}
