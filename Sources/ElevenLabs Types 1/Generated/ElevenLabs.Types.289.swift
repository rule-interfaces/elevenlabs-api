import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlayDTMFResultErrorModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PlayDTMFResultErrorModel.ResultType.playDtmfError)
        public let resultType: ElevenLabs.PlayDTMFResultErrorModel.ResultType
        @Absent(ElevenLabs.PlayDTMFResultErrorModel.Status.error)
        public let status: ElevenLabs.PlayDTMFResultErrorModel.Status
        public var error: String
        public var details: String?

        public init(error: String, details: String? = nil) {
            self.error = error
            self.details = details
            self.resultType = .playDtmfError
            self.status = .error
        }

        private init(resultType: ElevenLabs.PlayDTMFResultErrorModel.ResultType, status: ElevenLabs.PlayDTMFResultErrorModel.Status, error: String, details: String?) {
            self.resultType = resultType
            self.status = status
            self.error = error
            self.details = details
        }
    }
}

extension ElevenLabs.PlayDTMFResultErrorModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.PlayDTMFResultErrorModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.PlayDTMFResultErrorModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case playDtmfError = "play_dtmf_error"
    }
}

extension ElevenLabs.PlayDTMFResultErrorModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
