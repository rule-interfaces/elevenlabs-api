public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestRunResultSummary: Hashable, Sendable, JSON.Coded {
        public var testId: String
        public var testName: String
        public var buckets: [ElevenLabs.TestRunResultBucket]
        public var workflowNodeId: String?

        public init(testId: String, testName: String, buckets: [ElevenLabs.TestRunResultBucket], workflowNodeId: String? = nil) {
            self.testId = testId
            self.testName = testName
            self.buckets = buckets
            self.workflowNodeId = workflowNodeId
        }
    }
}
