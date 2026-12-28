public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceUserMemorySettings: Hashable, Sendable, JSON.Coded {
        public var retentionDays: Int64?

        public init(retentionDays: Int64? = nil) {
            self.retentionDays = retentionDays
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostWorkspaceSecretResponseModel: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.PostWorkspaceSecretResponseModel.TypeValue
        public var secretId: String
        public var name: String

        public init(secretId: String, name: String) {
            self.secretId = secretId
            self.name = name
            self.type = .stored
        }

        private init(type: ElevenLabs.PostWorkspaceSecretResponseModel.TypeValue, secretId: String, name: String) {
            self.type = type
            self.secretId = secretId
            self.name = name
        }
    }
}

extension ElevenLabs.PostWorkspaceSecretResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PostWorkspaceSecretResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stored
    }
}
