public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterSnapshotsResponseModel: Hashable, Sendable, JSON.Coded {
        public var snapshots: [ElevenLabs.ChapterSnapshotResponseModel]

        public init(snapshots: [ElevenLabs.ChapterSnapshotResponseModel]) {
            self.snapshots = snapshots
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterSnapshotExtendedResponseModel: Hashable, Sendable, JSON.Coded {
        public var chapterSnapshotId: String
        public var projectId: String
        public var chapterId: String
        public var createdAtUnix: Int64
        public var name: String
        public var characterAlignments: [ElevenLabs.CharacterAlignmentModel]

        public init(chapterSnapshotId: String, projectId: String, chapterId: String, createdAtUnix: Int64, name: String, characterAlignments: [ElevenLabs.CharacterAlignmentModel]) {
            self.chapterSnapshotId = chapterSnapshotId
            self.projectId = projectId
            self.chapterId = chapterId
            self.createdAtUnix = createdAtUnix
            self.name = name
            self.characterAlignments = characterAlignments
        }
    }
}
