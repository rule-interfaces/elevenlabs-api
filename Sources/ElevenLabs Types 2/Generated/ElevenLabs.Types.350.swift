import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ObjectSchema.TypeValue.object)
        public let type: ElevenLabs.ObjectSchema.TypeValue
        public var title: String?
        public var description: String?
        public var properties: [String: ElevenLabs.ContentSchema]?
        public var required: [String]?

        public init(title: String? = nil, description: String? = nil, properties: [String: ElevenLabs.ContentSchema]? = nil, required: [String]? = nil) {
            self.title = title
            self.description = description
            self.properties = properties
            self.required = required
            self.type = .object
        }

        private init(type: ElevenLabs.ObjectSchema.TypeValue, title: String?, description: String?, properties: [String: ElevenLabs.ContentSchema]?, required: [String]?) {
            self.type = type
            self.title = title
            self.description = description
            self.properties = properties
            self.required = required
        }
    }
}

extension ElevenLabs.ObjectSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ObjectSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}
