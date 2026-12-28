import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArraySchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ArraySchema.TypeValue.array)
        public let type: ElevenLabs.ArraySchema.TypeValue
        public var items: ElevenLabs.ContentSchema
        public var title: String?
        public var description: String?

        public init(items: ElevenLabs.ContentSchema, title: String? = nil, description: String? = nil) {
            self.items = items
            self.title = title
            self.description = description
            self.type = .array
        }

        private init(type: ElevenLabs.ArraySchema.TypeValue, items: ElevenLabs.ContentSchema, title: String?, description: String?) {
            self.type = type
            self.items = items
            self.title = title
            self.description = description
        }
    }
}

extension ElevenLabs.ArraySchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ArraySchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}
