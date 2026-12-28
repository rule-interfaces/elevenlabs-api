public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSecretEnvironmentVariableRequest: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.CreateSecretEnvironmentVariableRequest.TypeValue
        public var label: String
        public var values: [String: ElevenLabs.EnvironmentVariableSecretValueRequest]

        public init(label: String, values: [String: ElevenLabs.EnvironmentVariableSecretValueRequest]) {
            self.label = label
            self.values = values
            self.type = .secret
        }

        private init(type: ElevenLabs.CreateSecretEnvironmentVariableRequest.TypeValue, label: String, values: [String: ElevenLabs.EnvironmentVariableSecretValueRequest]) {
            self.type = type
            self.label = label
            self.values = values
        }
    }
}

extension ElevenLabs.CreateSecretEnvironmentVariableRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateSecretEnvironmentVariableRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secret
    }
}
