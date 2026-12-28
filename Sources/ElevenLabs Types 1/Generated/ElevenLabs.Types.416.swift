import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegerSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.IntegerSchema.TypeValue.integer)
        public let type: ElevenLabs.IntegerSchema.TypeValue
        public var title: String?
        public var description: String?

        public init(title: String? = nil, description: String? = nil) {
            self.title = title
            self.description = description
            self.type = .integer
        }

        private init(type: ElevenLabs.IntegerSchema.TypeValue, title: String?, description: String?) {
            self.type = type
            self.title = title
            self.description = description
        }
    }
}

extension ElevenLabs.IntegerSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.IntegerSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integer
    }
}
