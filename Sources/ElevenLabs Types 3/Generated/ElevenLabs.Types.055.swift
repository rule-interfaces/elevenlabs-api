public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAuthConnectionEnvironmentVariableRequest: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.CreateAuthConnectionEnvironmentVariableRequest.TypeValue
        public var label: String
        public var values: [String: ElevenLabs.EnvironmentVariableAuthConnectionValueRequest]

        public init(label: String, values: [String: ElevenLabs.EnvironmentVariableAuthConnectionValueRequest]) {
            self.label = label
            self.values = values
            self.type = .authConnection
        }

        private init(type: ElevenLabs.CreateAuthConnectionEnvironmentVariableRequest.TypeValue, label: String, values: [String: ElevenLabs.EnvironmentVariableAuthConnectionValueRequest]) {
            self.type = type
            self.label = label
            self.values = values
        }
    }
}

extension ElevenLabs.CreateAuthConnectionEnvironmentVariableRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateAuthConnectionEnvironmentVariableRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authConnection = "auth_connection"
    }
}
