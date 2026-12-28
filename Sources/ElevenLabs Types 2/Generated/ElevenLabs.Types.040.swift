public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcedureVersionRef: Hashable, Sendable, JSON.Coded {
        public var procedureId: String
        public var versionId: String

        public init(procedureId: String, versionId: String) {
            self.procedureId = procedureId
            self.versionId = versionId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleTestRunRequestModel: Hashable, Sendable, JSON.Coded {
        public var testId: String
        public var workflowNodeId: String?
        public var rootFolderId: String?
        public var rootFolderName: String?

        public init(testId: String, workflowNodeId: String? = nil, rootFolderId: String? = nil, rootFolderName: String? = nil) {
            self.testId = testId
            self.workflowNodeId = workflowNodeId
            self.rootFolderId = rootFolderId
            self.rootFolderName = rootFolderName
        }
    }
}
