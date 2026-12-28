import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerUserVerificationParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TriggerUserVerificationParams.SmbToolType.triggerUserVerification)
        public let smbToolType: ElevenLabs.TriggerUserVerificationParams.SmbToolType

        public init() {
            self.smbToolType = .triggerUserVerification
        }

        private init(smbToolType: ElevenLabs.TriggerUserVerificationParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.TriggerUserVerificationParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.TriggerUserVerificationParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case triggerUserVerification = "trigger_user_verification"
    }
}
