public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateStringEnvironmentVariableRequest: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.CreateStringEnvironmentVariableRequest.TypeValue
        public var label: String
        public var values: [String: String]

        public init(label: String, values: [String: String]) {
            self.label = label
            self.values = values
            self.type = .string
        }

        private init(type: ElevenLabs.CreateStringEnvironmentVariableRequest.TypeValue, label: String, values: [String: String]) {
            self.type = type
            self.label = label
            self.values = values
        }
    }
}

extension ElevenLabs.CreateStringEnvironmentVariableRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateStringEnvironmentVariableRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}
