public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStateToolErrorModelOutput: Hashable, Sendable, JSON.Coded {
        public let resultType: ElevenLabs.UpdateStateToolErrorModelOutput.ResultType
        public let status: ElevenLabs.UpdateStateToolErrorModelOutput.Status
        public var error: String

        public init(error: String) {
            self.error = error
            self.resultType = .updateStateError
            self.status = .error
        }

        private init(resultType: ElevenLabs.UpdateStateToolErrorModelOutput.ResultType, status: ElevenLabs.UpdateStateToolErrorModelOutput.Status, error: String) {
            self.resultType = resultType
            self.status = status
            self.error = error
        }
    }
}

extension ElevenLabs.UpdateStateToolErrorModelOutput.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolErrorModelOutput.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolErrorModelOutput {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateStateError = "update_state_error"
    }
}

extension ElevenLabs.UpdateStateToolErrorModelOutput {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
