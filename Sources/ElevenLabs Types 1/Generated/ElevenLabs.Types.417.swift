import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.BooleanSchema.TypeValue.boolean)
        public let type: ElevenLabs.BooleanSchema.TypeValue
        public var title: String?
        public var description: String?

        public init(title: String? = nil, description: String? = nil) {
            self.title = title
            self.description = description
            self.type = .boolean
        }

        private init(type: ElevenLabs.BooleanSchema.TypeValue, title: String?, description: String?) {
            self.type = type
            self.title = title
            self.description = description
        }
    }
}

extension ElevenLabs.BooleanSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.BooleanSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}
