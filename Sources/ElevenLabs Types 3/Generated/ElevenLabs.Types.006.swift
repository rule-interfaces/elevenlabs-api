public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSnapshotsResponseModel: Hashable, Sendable, JSON.Coded {
        public var snapshots: [ElevenLabs.ProjectSnapshotResponseModel]

        public init(snapshots: [ElevenLabs.ProjectSnapshotResponseModel]) {
            self.snapshots = snapshots
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSnapshotExtendedResponseModel: Hashable, Sendable, JSON.Coded {
        public var projectSnapshotId: String
        public var projectId: String
        public var createdAtUnix: Int64
        public var name: String
        public var characterAlignments: [ElevenLabs.CharacterAlignmentModel]
        public var audioDurationSecs: Double
        public var audioUpload: JSON?
        public var zipUpload: JSON?

        public init(
            projectSnapshotId: String,
            projectId: String,
            createdAtUnix: Int64,
            name: String,
            characterAlignments: [ElevenLabs.CharacterAlignmentModel],
            audioDurationSecs: Double,
            audioUpload: JSON? = nil,
            zipUpload: JSON? = nil
        ) {
            self.projectSnapshotId = projectSnapshotId
            self.projectId = projectId
            self.createdAtUnix = createdAtUnix
            self.name = name
            self.characterAlignments = characterAlignments
            self.audioDurationSecs = audioDurationSecs
            self.audioUpload = audioUpload
            self.zipUpload = zipUpload
        }
    }
}
