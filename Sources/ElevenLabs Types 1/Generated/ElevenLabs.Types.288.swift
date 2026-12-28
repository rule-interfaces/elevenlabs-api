import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlayDTMFResultSuccessModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PlayDTMFResultSuccessModel.ResultType.playDtmfSuccess)
        public let resultType: ElevenLabs.PlayDTMFResultSuccessModel.ResultType
        @Absent(ElevenLabs.PlayDTMFResultSuccessModel.Status.success)
        public let status: ElevenLabs.PlayDTMFResultSuccessModel.Status
        public var dtmfTones: String
        public var reason: String?

        public init(dtmfTones: String, reason: String? = nil) {
            self.dtmfTones = dtmfTones
            self.reason = reason
            self.resultType = .playDtmfSuccess
            self.status = .success
        }

        private init(resultType: ElevenLabs.PlayDTMFResultSuccessModel.ResultType, status: ElevenLabs.PlayDTMFResultSuccessModel.Status, dtmfTones: String, reason: String?) {
            self.resultType = resultType
            self.status = status
            self.dtmfTones = dtmfTones
            self.reason = reason
        }
    }
}

extension ElevenLabs.PlayDTMFResultSuccessModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.PlayDTMFResultSuccessModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.PlayDTMFResultSuccessModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case playDtmfSuccess = "play_dtmf_success"
    }
}

extension ElevenLabs.PlayDTMFResultSuccessModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
