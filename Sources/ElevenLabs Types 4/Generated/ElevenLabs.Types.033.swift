public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvAIWorkspaceStoredSecretConfig: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ConvAIWorkspaceStoredSecretConfig.TypeValue
        public var secretId: String
        public var name: String
        public var usedBy: ElevenLabs.ConvAIStoredSecretDependencies

        public init(secretId: String, name: String, usedBy: ElevenLabs.ConvAIStoredSecretDependencies) {
            self.secretId = secretId
            self.name = name
            self.usedBy = usedBy
            self.type = .stored
        }

        private init(type: ElevenLabs.ConvAIWorkspaceStoredSecretConfig.TypeValue, secretId: String, name: String, usedBy: ElevenLabs.ConvAIStoredSecretDependencies) {
            self.type = type
            self.secretId = secretId
            self.name = name
            self.usedBy = usedBy
        }
    }
}

extension ElevenLabs.ConvAIWorkspaceStoredSecretConfig.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConvAIWorkspaceStoredSecretConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stored
    }
}
