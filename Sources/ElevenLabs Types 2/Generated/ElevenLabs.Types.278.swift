import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestToolResultModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TestToolResultModel.ResultType.testingToolResult)
        public let resultType: ElevenLabs.TestToolResultModel.ResultType
        @Absent(ElevenLabs.TestToolResultModel.Status.success)
        public let status: ElevenLabs.TestToolResultModel.Status
        public var reason: String?
        public var toAgent: String?
        public var toNode: String?

        public init(reason: String? = nil, toAgent: String? = nil, toNode: String? = nil) {
            self.reason = reason
            self.toAgent = toAgent
            self.toNode = toNode
            self.resultType = .testingToolResult
            self.status = .success
        }

        private init(resultType: ElevenLabs.TestToolResultModel.ResultType, status: ElevenLabs.TestToolResultModel.Status, reason: String?, toAgent: String?, toNode: String?) {
            self.resultType = resultType
            self.status = status
            self.reason = reason
            self.toAgent = toAgent
            self.toNode = toNode
        }
    }
}

extension ElevenLabs.TestToolResultModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.TestToolResultModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.TestToolResultModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testingToolResult = "testing_tool_result"
    }
}

extension ElevenLabs.TestToolResultModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
