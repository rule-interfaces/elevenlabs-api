import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndCallToolResultModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.EndCallToolResultModel.ResultType.endCallSuccess)
        public let resultType: ElevenLabs.EndCallToolResultModel.ResultType
        @Absent(ElevenLabs.EndCallToolResultModel.Status.success)
        public let status: ElevenLabs.EndCallToolResultModel.Status
        public var reason: String?
        public var message: String?

        public init(reason: String? = nil, message: String? = nil) {
            self.reason = reason
            self.message = message
            self.resultType = .endCallSuccess
            self.status = .success
        }

        private init(resultType: ElevenLabs.EndCallToolResultModel.ResultType, status: ElevenLabs.EndCallToolResultModel.Status, reason: String?, message: String?) {
            self.resultType = resultType
            self.status = status
            self.reason = reason
            self.message = message
        }
    }
}

extension ElevenLabs.EndCallToolResultModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.EndCallToolResultModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.EndCallToolResultModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endCallSuccess = "end_call_success"
    }
}

extension ElevenLabs.EndCallToolResultModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
