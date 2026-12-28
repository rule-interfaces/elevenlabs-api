public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestInvocationSummaryResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAtUnixSecs: Int64
        public var testRunCount: Int64
        public var passedCount: Int64
        public var failedCount: Int64
        public var pendingCount: Int64
        public var cancelledCount: Int64
        public var title: String
        public var name: String?
        public var agentId: String?
        public var branchId: String?
        public var versionId: String?
        public var ranAgainstDraft: Bool?
        public var runsDivergedFromVersion: Bool?
        public var accessInfo: ElevenLabs.ResourceAccessInfo?
        public var repeatCount: Int64?
        public var cancelled: Bool?
        public var creditsUsed: Int64?
        public var totalPrice: Double?

        public init(
            id: String,
            createdAtUnixSecs: Int64,
            testRunCount: Int64,
            passedCount: Int64,
            failedCount: Int64,
            pendingCount: Int64,
            cancelledCount: Int64,
            title: String,
            name: String? = nil,
            agentId: String? = nil,
            branchId: String? = nil,
            versionId: String? = nil,
            ranAgainstDraft: Bool? = nil,
            runsDivergedFromVersion: Bool? = nil,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil,
            repeatCount: Int64? = nil,
            cancelled: Bool? = nil,
            creditsUsed: Int64? = nil,
            totalPrice: Double? = nil
        ) {
            self.id = id
            self.createdAtUnixSecs = createdAtUnixSecs
            self.testRunCount = testRunCount
            self.passedCount = passedCount
            self.failedCount = failedCount
            self.pendingCount = pendingCount
            self.cancelledCount = cancelledCount
            self.title = title
            self.name = name
            self.agentId = agentId
            self.branchId = branchId
            self.versionId = versionId
            self.ranAgainstDraft = ranAgainstDraft
            self.runsDivergedFromVersion = runsDivergedFromVersion
            self.accessInfo = accessInfo
            self.repeatCount = repeatCount
            self.cancelled = cancelled
            self.creditsUsed = creditsUsed
            self.totalPrice = totalPrice
        }
    }
}
