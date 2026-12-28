public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSummaryBatchSuccessfulResponseModel: Hashable, Sendable, JSON.Coded {
        public let status: ElevenLabs.AgentSummaryBatchSuccessfulResponseModel.Status
        public var data: ElevenLabs.AgentSummaryResponseModel

        public init(data: ElevenLabs.AgentSummaryResponseModel) {
            self.data = data
            self.status = .success
        }

        private init(status: ElevenLabs.AgentSummaryBatchSuccessfulResponseModel.Status, data: ElevenLabs.AgentSummaryResponseModel) {
            self.status = status
            self.data = data
        }
    }
}

extension ElevenLabs.AgentSummaryBatchSuccessfulResponseModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentSummaryBatchSuccessfulResponseModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
