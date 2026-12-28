import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStateToolErrorModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateStateToolErrorModelInput.ResultType.updateStateError)
        public let resultType: ElevenLabs.UpdateStateToolErrorModelInput.ResultType
        @Absent(ElevenLabs.UpdateStateToolErrorModelInput.Status.error)
        public let status: ElevenLabs.UpdateStateToolErrorModelInput.Status
        public var error: String

        public init(error: String) {
            self.error = error
            self.resultType = .updateStateError
            self.status = .error
        }

        private init(resultType: ElevenLabs.UpdateStateToolErrorModelInput.ResultType, status: ElevenLabs.UpdateStateToolErrorModelInput.Status, error: String) {
            self.resultType = resultType
            self.status = status
            self.error = error
        }
    }
}

extension ElevenLabs.UpdateStateToolErrorModelInput.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolErrorModelInput.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolErrorModelInput {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateStateError = "update_state_error"
    }
}

extension ElevenLabs.UpdateStateToolErrorModelInput {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
