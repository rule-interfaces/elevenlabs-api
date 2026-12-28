public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSnapshotResponseModel: Hashable, Sendable, JSON.Coded {
        public var projectSnapshotId: String
        public var projectId: String
        public var createdAtUnix: Int64
        public var name: String
        public var audioUpload: JSON?
        public var zipUpload: JSON?

        public init(projectSnapshotId: String, projectId: String, createdAtUnix: Int64, name: String, audioUpload: JSON? = nil, zipUpload: JSON? = nil) {
            self.projectSnapshotId = projectSnapshotId
            self.projectId = projectId
            self.createdAtUnix = createdAtUnix
            self.name = name
            self.audioUpload = audioUpload
            self.zipUpload = zipUpload
        }
    }
}
