public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String

        public init(agentId: String) {
            self.agentId = agentId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchFailureResponseModel: Hashable, Sendable, JSON.Coded {
        public let status: ElevenLabs.BatchFailureResponseModel.Status
        public var errorCode: Int64
        public var errorStatus: String
        public var errorMessage: String

        public init(errorCode: Int64, errorStatus: String, errorMessage: String) {
            self.errorCode = errorCode
            self.errorStatus = errorStatus
            self.errorMessage = errorMessage
            self.status = .failure
        }

        private init(status: ElevenLabs.BatchFailureResponseModel.Status, errorCode: Int64, errorStatus: String, errorMessage: String) {
            self.status = status
            self.errorCode = errorCode
            self.errorStatus = errorStatus
            self.errorMessage = errorMessage
        }
    }
}

extension ElevenLabs.BatchFailureResponseModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.BatchFailureResponseModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}
