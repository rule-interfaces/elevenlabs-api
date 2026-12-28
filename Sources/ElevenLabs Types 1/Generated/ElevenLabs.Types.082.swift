public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterSnapshotResponseModel: Hashable, Sendable, JSON.Coded {
        public var chapterSnapshotId: String
        public var projectId: String
        public var chapterId: String
        public var createdAtUnix: Int64
        public var name: String

        public init(chapterSnapshotId: String, projectId: String, chapterId: String, createdAtUnix: Int64, name: String) {
            self.chapterSnapshotId = chapterSnapshotId
            self.projectId = projectId
            self.chapterId = chapterId
            self.createdAtUnix = createdAtUnix
            self.name = name
        }
    }
}
