import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateUserVerificationCodeParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ValidateUserVerificationCodeParams.SmbToolType.validateUserVerificationCode)
        public let smbToolType: ElevenLabs.ValidateUserVerificationCodeParams.SmbToolType

        public init() {
            self.smbToolType = .validateUserVerificationCode
        }

        private init(smbToolType: ElevenLabs.ValidateUserVerificationCodeParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ValidateUserVerificationCodeParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ValidateUserVerificationCodeParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case validateUserVerificationCode = "validate_user_verification_code"
    }
}
