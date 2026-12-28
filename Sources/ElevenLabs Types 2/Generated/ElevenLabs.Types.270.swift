import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToAgentToolResultErrorModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToAgentToolResultErrorModel.ResultType.transferToAgentError)
        public let resultType: ElevenLabs.TransferToAgentToolResultErrorModel.ResultType
        @Absent(ElevenLabs.TransferToAgentToolResultErrorModel.Status.error)
        public let status: ElevenLabs.TransferToAgentToolResultErrorModel.Status
        public var fromAgent: String
        public var error: String

        public init(fromAgent: String, error: String) {
            self.fromAgent = fromAgent
            self.error = error
            self.resultType = .transferToAgentError
            self.status = .error
        }

        private init(resultType: ElevenLabs.TransferToAgentToolResultErrorModel.ResultType, status: ElevenLabs.TransferToAgentToolResultErrorModel.Status, fromAgent: String, error: String) {
            self.resultType = resultType
            self.status = status
            self.fromAgent = fromAgent
            self.error = error
        }
    }
}

extension ElevenLabs.TransferToAgentToolResultErrorModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToAgentToolResultErrorModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToAgentToolResultErrorModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToAgentError = "transfer_to_agent_error"
    }
}

extension ElevenLabs.TransferToAgentToolResultErrorModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
