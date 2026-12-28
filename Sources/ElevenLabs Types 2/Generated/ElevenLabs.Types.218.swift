public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestRunMetadata: Hashable, Sendable, JSON.Coded {
        public var workspaceId: String
        public var testName: String
        public var ranByUserEmail: String
        public var testType: ElevenLabs.TestRunMetadata.TestType?

        public init(workspaceId: String, testName: String, ranByUserEmail: String, testType: ElevenLabs.TestRunMetadata.TestType? = nil) {
            self.workspaceId = workspaceId
            self.testName = testName
            self.ranByUserEmail = ranByUserEmail
            self.testType = testType
        }
    }
}

extension ElevenLabs.TestRunMetadata.TestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "llm": .llm
            case "tool_call": .toolCall
            case "simulation": .simulation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .llm: "llm"
        case .toolCall: "tool_call"
        case .simulation: "simulation"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TestRunMetadata {
    public enum TestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case llm
        case toolCall
        case simulation
        case other(String)
    }
}
