import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.NumberSchema.TypeValue.number)
        public let type: ElevenLabs.NumberSchema.TypeValue
        public var title: String?
        public var description: String?
        public var `enum`: [Double]?

        public init(title: String? = nil, description: String? = nil, enum: [Double]? = nil) {
            self.title = title
            self.description = description
            self.`enum` = `enum`
            self.type = .number
        }

        private init(type: ElevenLabs.NumberSchema.TypeValue, title: String?, description: String?, enum: [Double]?) {
            self.type = type
            self.title = title
            self.description = description
            self.`enum` = `enum`
        }
    }
}

extension ElevenLabs.NumberSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.NumberSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}
