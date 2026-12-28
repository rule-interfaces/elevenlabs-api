public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitTestRunResponseModel: Hashable, Sendable, JSON.Coded {
        public var testRunId: String
        public var testInvocationId: String
        public var agentId: String
        public var status: ElevenLabs.UnitTestRunResponseModel.Status
        public var testId: String
        public var testInfo: ElevenLabs.UnitTestRunResponseModel.TestInfo?
        public var branchId: String?
        public var versionId: String?
        public var ranAgainstDraft: Bool?
        public var workflowNodeId: String?
        public var agentResponses: [ElevenLabs.ConversationHistoryTranscriptCommonModelOutput]?
        public var triggeredGuardrails: [ElevenLabs.TriggeredGuardrailCommonModel]?
        public var testName: String?
        public var conditionResult: ElevenLabs.TestConditionResultCommonModel?
        public var lastUpdatedAtUnix: Int64?
        public var metadata: ElevenLabs.TestRunMetadata?
        public var rootFolderId: String?
        public var rootFolderName: String?
        public var environment: String?
        public var creditsUsed: Int64?
        public var charging: ElevenLabs.ConversationChargingCommonModel?

        @inline(never)
        public init(
            testRunId: String,
            testInvocationId: String,
            agentId: String,
            status: ElevenLabs.UnitTestRunResponseModel.Status,
            testId: String,
            testInfo: ElevenLabs.UnitTestRunResponseModel.TestInfo? = nil,
            branchId: String? = nil,
            versionId: String? = nil,
            ranAgainstDraft: Bool? = nil,
            workflowNodeId: String? = nil,
            agentResponses: [ElevenLabs.ConversationHistoryTranscriptCommonModelOutput]? = nil,
            triggeredGuardrails: [ElevenLabs.TriggeredGuardrailCommonModel]? = nil,
            testName: String? = nil,
            conditionResult: ElevenLabs.TestConditionResultCommonModel? = nil,
            lastUpdatedAtUnix: Int64? = nil,
            metadata: ElevenLabs.TestRunMetadata? = nil,
            rootFolderId: String? = nil,
            rootFolderName: String? = nil,
            environment: String? = nil,
            creditsUsed: Int64? = nil,
            charging: ElevenLabs.ConversationChargingCommonModel? = nil
        ) {
            self.testRunId = testRunId
            self.testInvocationId = testInvocationId
            self.agentId = agentId
            self.status = status
            self.testId = testId
            self.testInfo = testInfo
            self.branchId = branchId
            self.versionId = versionId
            self.ranAgainstDraft = ranAgainstDraft
            self.workflowNodeId = workflowNodeId
            self.agentResponses = agentResponses
            self.triggeredGuardrails = triggeredGuardrails
            self.testName = testName
            self.conditionResult = conditionResult
            self.lastUpdatedAtUnix = lastUpdatedAtUnix
            self.metadata = metadata
            self.rootFolderId = rootFolderId
            self.rootFolderName = rootFolderName
            self.environment = environment
            self.creditsUsed = creditsUsed
            self.charging = charging
        }
    }
}

extension ElevenLabs.UnitTestRunResponseModel.TestInfo {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .responseUnitTestModel(try ElevenLabs.ResponseUnitTestModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool") { return .toolCallUnitTestModel(try ElevenLabs.ToolCallUnitTestModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("simulation") { return .simulationTestModel(try ElevenLabs.SimulationTestModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseUnitTestModel(let value): try ElevenLabs.ResponseUnitTestModel.coder.json(value)
                case .toolCallUnitTestModel(let value): try ElevenLabs.ToolCallUnitTestModel.coder.json(value)
                case .simulationTestModel(let value): try ElevenLabs.SimulationTestModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.UnitTestRunResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "passed": .passed
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .passed: "passed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.UnitTestRunResponseModel {
    public enum TestInfo: Hashable, Sendable, JSON.Coded {
        indirect case responseUnitTestModel(ElevenLabs.ResponseUnitTestModel)
        indirect case toolCallUnitTestModel(ElevenLabs.ToolCallUnitTestModel)
        indirect case simulationTestModel(ElevenLabs.SimulationTestModel)
        case other(JSON)
    }
}

extension ElevenLabs.UnitTestRunResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case passed
        case failed
        case cancelled
        case other(String)
    }
}
