import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceMailDetectionResultSuccessModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.VoiceMailDetectionResultSuccessModel.ResultType.voicemailDetectionSuccess)
        public let resultType: ElevenLabs.VoiceMailDetectionResultSuccessModel.ResultType
        @Absent(ElevenLabs.VoiceMailDetectionResultSuccessModel.Status.success)
        public let status: ElevenLabs.VoiceMailDetectionResultSuccessModel.Status
        public var voicemailMessage: String?
        public var reason: String?

        public init(voicemailMessage: String? = nil, reason: String? = nil) {
            self.voicemailMessage = voicemailMessage
            self.reason = reason
            self.resultType = .voicemailDetectionSuccess
            self.status = .success
        }

        private init(
            resultType: ElevenLabs.VoiceMailDetectionResultSuccessModel.ResultType,
            status: ElevenLabs.VoiceMailDetectionResultSuccessModel.Status,
            voicemailMessage: String?,
            reason: String?
        ) {
            self.resultType = resultType
            self.status = status
            self.voicemailMessage = voicemailMessage
            self.reason = reason
        }
    }
}

extension ElevenLabs.VoiceMailDetectionResultSuccessModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.VoiceMailDetectionResultSuccessModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.VoiceMailDetectionResultSuccessModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voicemailDetectionSuccess = "voicemail_detection_success"
    }
}

extension ElevenLabs.VoiceMailDetectionResultSuccessModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
