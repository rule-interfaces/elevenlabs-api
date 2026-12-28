public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityPolicyRule: Hashable, Sendable, JSON.Coded {
        public var verificationMethod: ElevenLabs.IdentityPolicyRule.VerificationMethod

        public init(verificationMethod: ElevenLabs.IdentityPolicyRule.VerificationMethod) {
            self.verificationMethod = verificationMethod
        }
    }
}

extension ElevenLabs.IdentityPolicyRule.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "workspace_asserted": .workspaceAsserted
            case "provider_asserted": .providerAsserted
            case "challenge_verified": .challengeVerified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .workspaceAsserted: "workspace_asserted"
        case .providerAsserted: "provider_asserted"
        case .challengeVerified: "challenge_verified"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.IdentityPolicyRule {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case workspaceAsserted
        case providerAsserted
        case challengeVerified
        case other(String)
    }
}
