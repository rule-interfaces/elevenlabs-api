public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWorkspaceSecretsResponseModel: Hashable, Sendable, JSON.Coded {
        public var secrets: [ElevenLabs.ConvAIWorkspaceStoredSecretConfig]
        public var nextCursor: String?

        public init(secrets: [ElevenLabs.ConvAIWorkspaceStoredSecretConfig], nextCursor: String? = nil) {
            self.secrets = secrets
            self.nextCursor = nextCursor
        }
    }
}
