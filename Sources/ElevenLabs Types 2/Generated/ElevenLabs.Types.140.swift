import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoicemailDetectionToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.VoicemailDetectionToolConfig.SystemToolType.voicemailDetection)
        public let systemToolType: ElevenLabs.VoicemailDetectionToolConfig.SystemToolType
        public var voicemailMessage: String?
        public var followUpToolId: String?

        public init(voicemailMessage: String? = nil, followUpToolId: String? = nil) {
            self.voicemailMessage = voicemailMessage
            self.followUpToolId = followUpToolId
            self.systemToolType = .voicemailDetection
        }

        private init(systemToolType: ElevenLabs.VoicemailDetectionToolConfig.SystemToolType, voicemailMessage: String?, followUpToolId: String?) {
            self.systemToolType = systemToolType
            self.voicemailMessage = voicemailMessage
            self.followUpToolId = followUpToolId
        }
    }
}

extension ElevenLabs.VoicemailDetectionToolConfig.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.VoicemailDetectionToolConfig {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voicemailDetection = "voicemail_detection"
    }
}
