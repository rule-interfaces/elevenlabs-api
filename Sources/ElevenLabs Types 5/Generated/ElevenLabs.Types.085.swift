public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceVerificationResponseModel: Hashable, Sendable, JSON.Coded {
        public var requiresVerification: Bool
        public var isVerified: Bool
        public var verificationFailures: [String]
        public var verificationAttemptsCount: Int64
        public var language: String?
        public var verificationAttempts: [ElevenLabs.VerificationAttemptResponseModel]?

        public init(
            requiresVerification: Bool,
            isVerified: Bool,
            verificationFailures: [String],
            verificationAttemptsCount: Int64,
            language: String? = nil,
            verificationAttempts: [ElevenLabs.VerificationAttemptResponseModel]? = nil
        ) {
            self.requiresVerification = requiresVerification
            self.isVerified = isVerified
            self.verificationFailures = verificationFailures
            self.verificationAttemptsCount = verificationAttemptsCount
            self.language = language
            self.verificationAttempts = verificationAttempts
        }
    }
}
