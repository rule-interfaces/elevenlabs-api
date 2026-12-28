public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMemorySettingsOutput: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var scale: ElevenLabs.UserMemorySettingsOutput.Scale?
        public var identityPolicy: ElevenLabs.IdentityPolicyOutput?

        public init(enabled: Bool? = nil, scale: ElevenLabs.UserMemorySettingsOutput.Scale? = nil, identityPolicy: ElevenLabs.IdentityPolicyOutput? = nil) {
            self.enabled = enabled
            self.scale = scale
            self.identityPolicy = identityPolicy
        }
    }
}

extension ElevenLabs.UserMemorySettingsOutput.Scale {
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

extension ElevenLabs.UserMemorySettingsOutput {
    public enum Scale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minimal
        case balanced
        case maximum
        case other(String)
    }
}
