public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTestSuiteInvocationResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var testRuns: [ElevenLabs.UnitTestRunResponseModel]
        public var name: String?
        public var agentId: String?
        public var branchId: String?
        public var versionId: String?
        public var ranAgainstDraft: Bool?
        public var createdAt: Int64?
        public var folderId: String?
        public var repeatCount: Int64?
        public var cancelled: Bool?
        public var bucketingStatus: ElevenLabs.GetTestSuiteInvocationResponseModel.BucketingStatus?
        public var resultGroups: [ElevenLabs.TestRunResultSummary]?

        public init(
            id: String,
            testRuns: [ElevenLabs.UnitTestRunResponseModel],
            name: String? = nil,
            agentId: String? = nil,
            branchId: String? = nil,
            versionId: String? = nil,
            ranAgainstDraft: Bool? = nil,
            createdAt: Int64? = nil,
            folderId: String? = nil,
            repeatCount: Int64? = nil,
            cancelled: Bool? = nil,
            bucketingStatus: ElevenLabs.GetTestSuiteInvocationResponseModel.BucketingStatus? = nil,
            resultGroups: [ElevenLabs.TestRunResultSummary]? = nil
        ) {
            self.id = id
            self.testRuns = testRuns
            self.name = name
            self.agentId = agentId
            self.branchId = branchId
            self.versionId = versionId
            self.ranAgainstDraft = ranAgainstDraft
            self.createdAt = createdAt
            self.folderId = folderId
            self.repeatCount = repeatCount
            self.cancelled = cancelled
            self.bucketingStatus = bucketingStatus
            self.resultGroups = resultGroups
        }
    }
}

extension ElevenLabs.GetTestSuiteInvocationResponseModel.BucketingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetTestSuiteInvocationResponseModel {
    public enum BucketingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case other(String)
    }
}
