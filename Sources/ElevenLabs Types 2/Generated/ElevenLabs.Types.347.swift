import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.StringSchema.TypeValue.string)
        public let type: ElevenLabs.StringSchema.TypeValue
        public var title: String?
        public var description: String?
        public var `enum`: [String]?

        public init(title: String? = nil, description: String? = nil, enum: [String]? = nil) {
            self.title = title
            self.description = description
            self.`enum` = `enum`
            self.type = .string
        }

        private init(type: ElevenLabs.StringSchema.TypeValue, title: String?, description: String?, enum: [String]?) {
            self.type = type
            self.title = title
            self.description = description
            self.`enum` = `enum`
        }
    }
}

extension ElevenLabs.StringSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.StringSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}
