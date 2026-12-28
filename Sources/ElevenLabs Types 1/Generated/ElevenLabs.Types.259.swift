import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIFunctionTool: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OpenAIFunctionTool.TypeValue.function)
        public let type: ElevenLabs.OpenAIFunctionTool.TypeValue
        public var name: String
        public var description: String?
        public var parameters: JSON?
        public var responseTimeoutSecs: Int64?

        public init(name: String, description: String? = nil, parameters: JSON? = nil, responseTimeoutSecs: Int64? = nil) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.responseTimeoutSecs = responseTimeoutSecs
            self.type = .function
        }

        private init(type: ElevenLabs.OpenAIFunctionTool.TypeValue, name: String, description: String?, parameters: JSON?, responseTimeoutSecs: Int64?) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
            self.responseTimeoutSecs = responseTimeoutSecs
        }
    }
}

extension ElevenLabs.OpenAIFunctionTool.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.OpenAIFunctionTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
