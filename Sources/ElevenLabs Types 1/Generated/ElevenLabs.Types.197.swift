public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachedTestModel: Hashable, Sendable, JSON.Coded {
        public var testId: String
        public var workflowNodeId: String?

        public init(testId: String, workflowNodeId: String? = nil) {
            self.testId = testId
            self.workflowNodeId = workflowNodeId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FocusGuardrail: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool?

        public init(isEnabled: Bool? = nil) {
            self.isEnabled = isEnabled
        }
    }
}
