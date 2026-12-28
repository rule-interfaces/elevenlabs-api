import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkipTurnToolResponseModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SkipTurnToolResponseModel.ResultType.skipTurnSuccess)
        public let resultType: ElevenLabs.SkipTurnToolResponseModel.ResultType
        @Absent(ElevenLabs.SkipTurnToolResponseModel.Status.success)
        public let status: ElevenLabs.SkipTurnToolResponseModel.Status
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
            self.resultType = .skipTurnSuccess
            self.status = .success
        }

        private init(resultType: ElevenLabs.SkipTurnToolResponseModel.ResultType, status: ElevenLabs.SkipTurnToolResponseModel.Status, reason: String?) {
            self.resultType = resultType
            self.status = status
            self.reason = reason
        }
    }
}

extension ElevenLabs.SkipTurnToolResponseModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.SkipTurnToolResponseModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.SkipTurnToolResponseModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipTurnSuccess = "skip_turn_success"
    }
}

extension ElevenLabs.SkipTurnToolResponseModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
