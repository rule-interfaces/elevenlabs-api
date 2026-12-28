import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStateToolSuccessModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateStateToolSuccessModelInput.ResultType.updateStateSuccess)
        public let resultType: ElevenLabs.UpdateStateToolSuccessModelInput.ResultType
        @Absent(ElevenLabs.UpdateStateToolSuccessModelInput.Status.success)
        public let status: ElevenLabs.UpdateStateToolSuccessModelInput.Status
        public var updates: JSON?

        public init(updates: JSON? = nil) {
            self.updates = updates
            self.resultType = .updateStateSuccess
            self.status = .success
        }

        private init(resultType: ElevenLabs.UpdateStateToolSuccessModelInput.ResultType, status: ElevenLabs.UpdateStateToolSuccessModelInput.Status, updates: JSON?) {
            self.resultType = resultType
            self.status = status
            self.updates = updates
        }
    }
}

extension ElevenLabs.UpdateStateToolSuccessModelInput.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolSuccessModelInput.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolSuccessModelInput {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateStateSuccess = "update_state_success"
    }
}

extension ElevenLabs.UpdateStateToolSuccessModelInput {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
