public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStateToolSuccessModelOutput: Hashable, Sendable, JSON.Coded {
        public let resultType: ElevenLabs.UpdateStateToolSuccessModelOutput.ResultType
        public let status: ElevenLabs.UpdateStateToolSuccessModelOutput.Status
        public var updates: JSON

        public init(updates: JSON) {
            self.updates = updates
            self.resultType = .updateStateSuccess
            self.status = .success
        }

        private init(resultType: ElevenLabs.UpdateStateToolSuccessModelOutput.ResultType, status: ElevenLabs.UpdateStateToolSuccessModelOutput.Status, updates: JSON) {
            self.resultType = resultType
            self.status = status
            self.updates = updates
        }
    }
}

extension ElevenLabs.UpdateStateToolSuccessModelOutput.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolSuccessModelOutput.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolSuccessModelOutput {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateStateSuccess = "update_state_success"
    }
}

extension ElevenLabs.UpdateStateToolSuccessModelOutput {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
