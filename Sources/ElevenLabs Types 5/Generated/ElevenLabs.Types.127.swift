public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMemorySettingsInput: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var scale: ElevenLabs.UserMemorySettingsInput.Scale?
        public var identityPolicy: ElevenLabs.IdentityPolicyInput?

        public init(enabled: Bool? = nil, scale: ElevenLabs.UserMemorySettingsInput.Scale? = nil, identityPolicy: ElevenLabs.IdentityPolicyInput? = nil) {
            self.enabled = enabled
            self.scale = scale
            self.identityPolicy = identityPolicy
        }
    }
}

extension ElevenLabs.UserMemorySettingsInput.Scale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minimal": .minimal
            case "balanced": .balanced
            case "maximum": .maximum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minimal: "minimal"
        case .balanced: "balanced"
        case .maximum: "maximum"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.UserMemorySettingsInput {
    public enum Scale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minimal
        case balanced
        case maximum
        case other(String)
    }
}
